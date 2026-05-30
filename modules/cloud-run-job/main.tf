locals {
  runtime_service_account_email = var.create_service_account ? google_service_account.runtime[0].email : var.service_account_email
  scheduler_service_account_email = (
    var.scheduler_service_account_email != null && trimspace(var.scheduler_service_account_email) != ""
  ) ? var.scheduler_service_account_email : local.runtime_service_account_email

  image = (
    var.image != null && trimspace(var.image) != ""
  ) ? var.image : "${var.image_registry}/${var.image_repository}:${var.image_tag}"

  workflow_file_value = var.workflow_source == "env" ? "env:BLACKSTART_WORKFLOW_YAML" : "gs://${var.workflow_gcs_bucket}/${var.workflow_gcs_object}"

  base_env = merge(
    {
      BLACKSTART_WORKFLOW_FILE = local.workflow_file_value
    },
    var.workflow_source == "env" ? { BLACKSTART_WORKFLOW_YAML = var.workflow_yaml } : {}
  )

  merged_env = merge(local.base_env, var.container_env)

  direct_vpc = trimspace(var.vpc_subnetwork) != ""
}

resource "google_service_account" "runtime" {
  count = var.create_service_account ? 1 : 0

  project      = var.project_id
  account_id   = "${var.name}-runtime"
  display_name = "Blackstart Cloud Run runtime (${var.name})"
  description  = "Runtime identity for Blackstart Cloud Run job executions."
}

resource "google_cloud_run_v2_job" "this" {
  name     = var.name
  location = var.region
  project  = var.project_id
  labels   = var.labels

  template {
    template {
      service_account = local.runtime_service_account_email

      dynamic "vpc_access" {
        for_each = local.direct_vpc ? [1] : []
        content {
          egress = var.vpc_egress

          network_interfaces {
            subnetwork = var.vpc_subnetwork
            tags       = var.vpc_network_tags
          }
        }
      }

      containers {
        image = local.image
        args  = var.container_args

        dynamic "env" {
          for_each = local.merged_env
          content {
            name  = env.key
            value = env.value
          }
        }

        dynamic "env" {
          for_each = var.container_env_secrets
          content {
            name = env.key
            value_source {
              secret_key_ref {
                secret  = env.value.secret
                version = env.value.version
              }
            }
          }
        }
      }
    }
  }
}

resource "google_cloud_run_v2_job_iam_member" "scheduler_invoker" {
  project  = var.project_id
  location = var.region
  name     = google_cloud_run_v2_job.this.name
  role     = "roles/run.invoker"
  member   = "serviceAccount:${local.scheduler_service_account_email}"
}

resource "google_cloud_scheduler_job" "this" {
  name             = "${var.name}-schedule"
  project          = var.project_id
  region           = var.region
  schedule         = var.schedule
  time_zone        = var.time_zone
  attempt_deadline = var.attempt_deadline

  retry_config {
    retry_count = var.max_retries
  }

  http_target {
    http_method = "POST"
    uri         = "https://run.googleapis.com/v2/projects/${var.project_id}/locations/${var.region}/jobs/${google_cloud_run_v2_job.this.name}:run"
    body        = base64encode("{}")

    oauth_token {
      service_account_email = local.scheduler_service_account_email
      scope                 = "https://www.googleapis.com/auth/cloud-platform"
    }
  }
}

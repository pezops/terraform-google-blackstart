provider "google" {
  project = var.project_id
  region  = var.region
}

data "google_compute_subnetwork" "default" {
  project = var.project_id
  region  = var.region
  name    = "default"
}

resource "random_id" "suffix" {
  byte_length = 3
}

locals {
  workflow_object_name = "workflows/example-cloud-run.yaml"
  bucket_name          = "${var.project_id}-blackstart-test-${random_id.suffix.hex}"
  remote_repo_id       = "ghcr-remote"
  subnetwork_ref       = "projects/${var.project_id}/regions/${var.region}/subnetworks/${data.google_compute_subnetwork.default.name}"
}

resource "google_storage_bucket" "workflow" {
  name                        = local.bucket_name
  project                     = var.project_id
  location                    = var.region
  uniform_bucket_level_access = true
  force_destroy               = true
}

resource "google_storage_bucket_object" "workflow" {
  name         = local.workflow_object_name
  bucket       = google_storage_bucket.workflow.name
  source       = "${path.module}/workflow.yaml"
  content_type = "application/yaml"
}

resource "google_artifact_registry_repository" "ghcr_remote" {
  project       = var.project_id
  location      = var.region
  repository_id = local.remote_repo_id
  description   = "Remote Docker repo proxy for ghcr.io"
  format        = "DOCKER"
  mode          = "REMOTE_REPOSITORY"

  remote_repository_config {
    description = "Proxy ghcr.io for Cloud Run image pull compatibility"
    docker_repository {
      custom_repository {
        uri = "https://ghcr.io"
      }
    }
  }
}

module "blackstart_job" {
  source = "../../modules/cloud-run-job"

  project_id       = var.project_id
  region           = var.region
  name             = var.name
  image_registry   = google_artifact_registry_repository.ghcr_remote.registry_uri
  image_repository = "pezops/blackstart"
  image_tag        = "0.1.13"
  schedule         = var.schedule

  workflow_source     = "gcs"
  workflow_gcs_bucket = google_storage_bucket.workflow.name
  workflow_gcs_object = google_storage_bucket_object.workflow.name

  vpc_subnetwork = local.subnetwork_ref

  labels = {
    purpose = "blackstart-cloud-run-test"
  }

  depends_on = [
    google_artifact_registry_repository.ghcr_remote
  ]
}

resource "google_storage_bucket_iam_member" "runtime_object_reader" {
  bucket = google_storage_bucket.workflow.name
  role   = "roles/storage.objectViewer"
  member = "serviceAccount:${module.blackstart_job.runtime_service_account_email}"
}

resource "google_project_iam_member" "runtime_cloudsql_admin" {
  project = var.project_id
  role    = "roles/cloudsql.admin"
  member  = "serviceAccount:${module.blackstart_job.runtime_service_account_email}"
}

resource "google_project_iam_member" "runtime_cloudsql_viewer" {
  project = var.project_id
  role    = "roles/cloudsql.viewer"
  member  = "serviceAccount:${module.blackstart_job.runtime_service_account_email}"
}

resource "google_project_iam_member" "runtime_cloudsql_client" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${module.blackstart_job.runtime_service_account_email}"
}

resource "google_project_iam_member" "runtime_cloudsql_instance_user" {
  project = var.project_id
  role    = "roles/cloudsql.instanceUser"
  member  = "serviceAccount:${module.blackstart_job.runtime_service_account_email}"
}

variable "project_id" {
  type        = string
  description = "Google Cloud project ID."
}

variable "region" {
  type        = string
  description = "Google Cloud region for Cloud Run job and Cloud Scheduler."
}

variable "name" {
  type        = string
  description = "Base name used for the Cloud Run job and Scheduler Job."
  default     = "blackstart"
}

variable "image_registry" {
  type        = string
  description = "Container registry host."
  default     = "ghcr.io"
}

variable "image_repository" {
  type        = string
  description = "Container image repository."
  default     = "pezops/blackstart"
}

variable "image_tag" {
  type        = string
  description = "Container image tag."
  default     = "latest"
}

variable "image" {
  type        = string
  description = "Optional full image reference override. If set, it takes precedence over image_registry/image_repository/image_tag."
  default     = null
}

variable "schedule" {
  type        = string
  description = "Cloud Scheduler cron expression."
  default     = "0 * * * *"
}

variable "time_zone" {
  type        = string
  description = "Cloud Scheduler time zone."
  default     = "Etc/UTC"
}

variable "create_service_account" {
  type        = bool
  description = "Create a runtime service account for the Cloud Run job."
  default     = true
}

variable "service_account_email" {
  type        = string
  description = "Existing runtime service account email. Required when create_service_account=false."
  default     = null

  validation {
    condition     = var.create_service_account || (var.service_account_email != null && trimspace(var.service_account_email) != "")
    error_message = "service_account_email must be set when create_service_account=false."
  }
}

variable "scheduler_service_account_email" {
  type        = string
  description = "Optional scheduler caller service account email. Defaults to runtime service account email."
  default     = null
}

variable "container_args" {
  type        = list(string)
  description = "Container args passed to the Cloud Run job."
  default     = []
}

variable "container_env" {
  type        = map(string)
  description = "Additional plain-text environment variables for the Cloud Run job."
  default     = {}
}

variable "container_env_secrets" {
  type = map(object({
    secret  = string
    version = optional(string, "latest")
  }))
  description = "Secret Manager-backed environment variables keyed by env var name."
  default     = {}
}

variable "vpc_egress" {
  type        = string
  description = "Optional VPC egress mode (ALL_TRAFFIC or PRIVATE_RANGES_ONLY)."
  default     = "PRIVATE_RANGES_ONLY"
}

variable "vpc_subnetwork" {
  type        = string
  description = "Direct VPC egress subnetwork (name or self link). Required."
}

variable "vpc_network_tags" {
  type        = list(string)
  description = "Optional network tags for direct VPC egress."
  default     = []
}

variable "max_retries" {
  type        = number
  description = "Cloud Scheduler retry count."
  default     = 0
}

variable "attempt_deadline" {
  type        = string
  description = "Optional Cloud Scheduler attempt deadline duration (for example 180s)."
  default     = null
}

variable "labels" {
  type        = map(string)
  description = "Labels applied to created resources where supported."
  default     = {}
}

variable "workflow_source" {
  type        = string
  description = "Workflow source mode. Allowed values: env, gcs."
  default     = "env"

  validation {
    condition     = contains(["env", "gcs"], var.workflow_source)
    error_message = "workflow_source must be one of: env, gcs."
  }
}

variable "workflow_yaml" {
  type        = string
  description = "Workflow YAML content. Required when workflow_source=env."
  default     = null

  validation {
    condition = (
      var.workflow_source != "env" ||
      (var.workflow_yaml != null && trimspace(var.workflow_yaml) != "")
    )
    error_message = "workflow_yaml must be set when workflow_source=env."
  }
}

variable "workflow_gcs_bucket" {
  type        = string
  description = "GCS bucket name containing workflow YAML. Required when workflow_source=gcs."
  default     = null

  validation {
    condition = (
      var.workflow_source != "gcs" ||
      (var.workflow_gcs_bucket != null && trimspace(var.workflow_gcs_bucket) != "")
    )
    error_message = "workflow_gcs_bucket must be set when workflow_source=gcs."
  }
}

variable "workflow_gcs_object" {
  type        = string
  description = "GCS object path containing workflow YAML. Required when workflow_source=gcs."
  default     = null

  validation {
    condition = (
      var.workflow_source != "gcs" ||
      (var.workflow_gcs_object != null && trimspace(var.workflow_gcs_object) != "")
    )
    error_message = "workflow_gcs_object must be set when workflow_source=gcs."
  }
}

variable "project_id" {
  type        = string
  description = "Google Cloud project ID."
}

variable "region" {
  type        = string
  description = "Google Cloud region."
}

variable "name" {
  type        = string
  description = "Base name for the Cloud Run job, Scheduler job, and related resources."
  default     = "blackstart"
}

variable "schedule" {
  type        = string
  description = "Cloud Scheduler cron expression for scheduling the Cloud Run job."
  default     = "*/3 * * * *"
}

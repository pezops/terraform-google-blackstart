output "job_name" {
  description = "Cloud Run job name."
  value       = google_cloud_run_v2_job.this.name
}

output "job_id" {
  description = "Cloud Run job resource ID."
  value       = google_cloud_run_v2_job.this.id
}

output "scheduler_job_name" {
  description = "Cloud Scheduler job name."
  value       = google_cloud_scheduler_job.this.name
}

output "runtime_service_account_email" {
  description = "Runtime service account email used by the Cloud Run job."
  value       = local.runtime_service_account_email
}

output "scheduler_service_account_email" {
  description = "Scheduler caller service account email."
  value       = local.scheduler_service_account_email
}

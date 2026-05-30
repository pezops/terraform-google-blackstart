output "bucket_name" {
  value = google_storage_bucket.workflow.name
}

output "workflow_object" {
  value = google_storage_bucket_object.workflow.name
}

output "job_name" {
  value = module.blackstart_job.job_name
}

output "scheduler_job_name" {
  value = module.blackstart_job.scheduler_job_name
}

output "runtime_service_account_email" {
  value = module.blackstart_job.runtime_service_account_email
}

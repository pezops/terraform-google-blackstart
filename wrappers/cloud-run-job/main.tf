module "wrapper" {
  source = "../../modules/cloud-run-job"

  for_each = var.items

  attempt_deadline                = try(each.value.attempt_deadline, var.defaults.attempt_deadline, null)
  container_args                  = try(each.value.container_args, var.defaults.container_args, [])
  container_env                   = try(each.value.container_env, var.defaults.container_env, {})
  container_env_secrets           = try(each.value.container_env_secrets, var.defaults.container_env_secrets, {})
  create_service_account          = try(each.value.create_service_account, var.defaults.create_service_account, true)
  image                           = try(each.value.image, var.defaults.image, null)
  image_registry                  = try(each.value.image_registry, var.defaults.image_registry, "ghcr.io")
  image_repository                = try(each.value.image_repository, var.defaults.image_repository, "pezops/blackstart")
  image_tag                       = try(each.value.image_tag, var.defaults.image_tag, "latest")
  labels                          = try(each.value.labels, var.defaults.labels, {})
  max_retries                     = try(each.value.max_retries, var.defaults.max_retries, 0)
  name                            = try(each.value.name, var.defaults.name, "blackstart")
  project_id                      = try(each.value.project_id, var.defaults.project_id)
  region                          = try(each.value.region, var.defaults.region)
  schedule                        = try(each.value.schedule, var.defaults.schedule, "0 * * * *")
  scheduler_service_account_email = try(each.value.scheduler_service_account_email, var.defaults.scheduler_service_account_email, null)
  service_account_email           = try(each.value.service_account_email, var.defaults.service_account_email, null)
  time_zone                       = try(each.value.time_zone, var.defaults.time_zone, "Etc/UTC")
  vpc_egress                      = try(each.value.vpc_egress, var.defaults.vpc_egress, "PRIVATE_RANGES_ONLY")
  vpc_network_tags                = try(each.value.vpc_network_tags, var.defaults.vpc_network_tags, [])
  vpc_subnetwork                  = try(each.value.vpc_subnetwork, var.defaults.vpc_subnetwork)
  workflow_gcs_bucket             = try(each.value.workflow_gcs_bucket, var.defaults.workflow_gcs_bucket, null)
  workflow_gcs_object             = try(each.value.workflow_gcs_object, var.defaults.workflow_gcs_object, null)
  workflow_source                 = try(each.value.workflow_source, var.defaults.workflow_source, "env")
  workflow_yaml                   = try(each.value.workflow_yaml, var.defaults.workflow_yaml, null)
}

# Google Cloud Run Job

Creates a scheduled Cloud Run job for Blackstart.

This module creates the Cloud Run job, Cloud Scheduler cron job trigger, optional runtime service
account, and Scheduler invoker IAM binding. Runtime permissions for workflow backends, Cloud SQL, or
other systems are intentionally managed by the caller.

## Usage

```hcl
module "blackstart_job" {
  source = "pezops/blackstart/google//modules/cloud-run-job"

  project_id = var.project_id
  region     = var.region

  name           = "blackstart"
  image_registry = "us-central1-docker.pkg.dev/my-project-id/ghcr-remote"
  image_tag      = "0.1.13"
  schedule       = "0 * * * *"

  workflow_source = "env"
  workflow_yaml   = file("${path.module}/workflow.yaml")

  vpc_subnetwork = "projects/my-project-id/regions/us-central1/subnetworks/default"
}
```

For `workflow_source = "gcs"`, the caller must grant the runtime service account read access to the
referenced object.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_google"></a> [google](#requirement\_google) | >= 5.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | >= 5.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [google_cloud_run_v2_job.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_run_v2_job) | resource |
| [google_cloud_run_v2_job_iam_member.scheduler_invoker](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_run_v2_job_iam_member) | resource |
| [google_cloud_scheduler_job.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/cloud_scheduler_job) | resource |
| [google_service_account.runtime](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_attempt_deadline"></a> [attempt\_deadline](#input\_attempt\_deadline) | Optional Cloud Scheduler attempt deadline duration (for example 180s). | `string` | `null` | no |
| <a name="input_container_args"></a> [container\_args](#input\_container\_args) | Container args passed to the Cloud Run job. | `list(string)` | `[]` | no |
| <a name="input_container_env"></a> [container\_env](#input\_container\_env) | Additional plain-text environment variables for the Cloud Run job. | `map(string)` | `{}` | no |
| <a name="input_container_env_secrets"></a> [container\_env\_secrets](#input\_container\_env\_secrets) | Secret Manager-backed environment variables keyed by env var name. | <pre>map(object({<br/>    secret  = string<br/>    version = optional(string, "latest")<br/>  }))</pre> | `{}` | no |
| <a name="input_create_service_account"></a> [create\_service\_account](#input\_create\_service\_account) | Create a runtime service account for the Cloud Run job. | `bool` | `true` | no |
| <a name="input_image"></a> [image](#input\_image) | Optional full image reference override. If set, it takes precedence over image\_registry/image\_repository/image\_tag. | `string` | `null` | no |
| <a name="input_image_registry"></a> [image\_registry](#input\_image\_registry) | Container registry host. | `string` | `"ghcr.io"` | no |
| <a name="input_image_repository"></a> [image\_repository](#input\_image\_repository) | Container image repository. | `string` | `"pezops/blackstart"` | no |
| <a name="input_image_tag"></a> [image\_tag](#input\_image\_tag) | Container image tag. | `string` | `"latest"` | no |
| <a name="input_labels"></a> [labels](#input\_labels) | Labels applied to created resources where supported. | `map(string)` | `{}` | no |
| <a name="input_max_retries"></a> [max\_retries](#input\_max\_retries) | Cloud Scheduler retry count. | `number` | `0` | no |
| <a name="input_name"></a> [name](#input\_name) | Base name used for the Cloud Run job and Scheduler Job. | `string` | `"blackstart"` | no |
| <a name="input_project_id"></a> [project\_id](#input\_project\_id) | Google Cloud project ID. | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | Google Cloud region for Cloud Run job and Cloud Scheduler. | `string` | n/a | yes |
| <a name="input_schedule"></a> [schedule](#input\_schedule) | Cloud Scheduler cron expression. | `string` | `"0 * * * *"` | no |
| <a name="input_scheduler_service_account_email"></a> [scheduler\_service\_account\_email](#input\_scheduler\_service\_account\_email) | Optional scheduler caller service account email. Defaults to runtime service account email. | `string` | `null` | no |
| <a name="input_service_account_email"></a> [service\_account\_email](#input\_service\_account\_email) | Existing runtime service account email. Required when create\_service\_account=false. | `string` | `null` | no |
| <a name="input_time_zone"></a> [time\_zone](#input\_time\_zone) | Cloud Scheduler time zone. | `string` | `"Etc/UTC"` | no |
| <a name="input_vpc_egress"></a> [vpc\_egress](#input\_vpc\_egress) | Optional VPC egress mode (ALL\_TRAFFIC or PRIVATE\_RANGES\_ONLY). | `string` | `"PRIVATE_RANGES_ONLY"` | no |
| <a name="input_vpc_network_tags"></a> [vpc\_network\_tags](#input\_vpc\_network\_tags) | Optional network tags for direct VPC egress. | `list(string)` | `[]` | no |
| <a name="input_vpc_subnetwork"></a> [vpc\_subnetwork](#input\_vpc\_subnetwork) | Direct VPC egress subnetwork (name or self link). Required. | `string` | n/a | yes |
| <a name="input_workflow_gcs_bucket"></a> [workflow\_gcs\_bucket](#input\_workflow\_gcs\_bucket) | GCS bucket name containing workflow YAML. Required when workflow\_source=gcs. | `string` | `null` | no |
| <a name="input_workflow_gcs_object"></a> [workflow\_gcs\_object](#input\_workflow\_gcs\_object) | GCS object path containing workflow YAML. Required when workflow\_source=gcs. | `string` | `null` | no |
| <a name="input_workflow_source"></a> [workflow\_source](#input\_workflow\_source) | Workflow source mode. Allowed values: env, gcs. | `string` | `"env"` | no |
| <a name="input_workflow_yaml"></a> [workflow\_yaml](#input\_workflow\_yaml) | Workflow YAML content. Required when workflow\_source=env. | `string` | `null` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_job_id"></a> [job\_id](#output\_job\_id) | Cloud Run job resource ID. |
| <a name="output_job_name"></a> [job\_name](#output\_job\_name) | Cloud Run job name. |
| <a name="output_runtime_service_account_email"></a> [runtime\_service\_account\_email](#output\_runtime\_service\_account\_email) | Runtime service account email used by the Cloud Run job. |
| <a name="output_scheduler_job_name"></a> [scheduler\_job\_name](#output\_scheduler\_job\_name) | Cloud Scheduler job name. |
| <a name="output_scheduler_service_account_email"></a> [scheduler\_service\_account\_email](#output\_scheduler\_service\_account\_email) | Scheduler caller service account email. |
<!-- END_TF_DOCS -->

## License

Apache-2.0 Licensed. See [LICENSE](../../LICENSE).

# Blackstart Cloud Run Job – Full Example

This example deploys the `cloud-run-job` module with a GCS-hosted workflow and supporting Google
Cloud resources. It demonstrates a more complete Blackstart Cloud Run job configuration, including
an Artifact Registry remote repository to proxy the `ghcr.io` registry for the container image and
IAM grants for the runtime service account.

The example creates:

- A GCS bucket and object for `workflow.yaml`.
- An Artifact Registry remote Docker repository that proxies `ghcr.io`.
- A Cloud Run job and Cloud Scheduler cron job through the `cloud-run-job` module.
- IAM grants that let the runtime service account read the workflow object and manage Cloud SQL.

The example does not create a Cloud SQL instance or database, but the runtime service account is
granted the necessary permissions to manage Cloud SQL resources. This is only an example and the
Cloud SQL instance would normally already exist.

## Usage

Fill the required variables in the `terraform.tfvars.sample` file located in this directory, then
copy it to `terraform.tfvars`.

```shell
cp terraform.tfvars.sample terraform.tfvars
terraform init
terraform plan
terraform apply
```

To remove the resources:

```shell
terraform destroy
```

## Workflow

The workflow is uploaded from [`workflow.yaml`](./workflow.yaml) to GCS and the module is configured
with:

```hcl
workflow_source     = "gcs"
workflow_gcs_bucket = google_storage_bucket.workflow.name
workflow_gcs_object = google_storage_bucket_object.workflow.name
```

This example grants the module runtime service account `roles/storage.objectViewer` on the workflow
bucket so the job can read the workflow at execution time.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_google"></a> [google](#requirement\_google) | >= 5.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.6 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | >= 5.0 |
| <a name="provider_random"></a> [random](#provider\_random) | >= 3.6 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_blackstart_job"></a> [blackstart\_job](#module\_blackstart\_job) | ../../modules/cloud-run-job | n/a |

## Resources

| Name | Type |
| ---- | ---- |
| [google_artifact_registry_repository.ghcr_remote](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/artifact_registry_repository) | resource |
| [google_project_iam_member.runtime_cloudsql_admin](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/project_iam_member) | resource |
| [google_project_iam_member.runtime_cloudsql_client](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/project_iam_member) | resource |
| [google_project_iam_member.runtime_cloudsql_instance_user](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/project_iam_member) | resource |
| [google_project_iam_member.runtime_cloudsql_viewer](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/project_iam_member) | resource |
| [google_storage_bucket.workflow](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket) | resource |
| [google_storage_bucket_iam_member.runtime_object_reader](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket_iam_member) | resource |
| [google_storage_bucket_object.workflow](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket_object) | resource |
| [random_id.suffix](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/id) | resource |
| [google_compute_subnetwork.default](https://registry.terraform.io/providers/hashicorp/google/latest/docs/data-sources/compute_subnetwork) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_name"></a> [name](#input\_name) | Base name for the Cloud Run job, Scheduler job, and related resources. | `string` | `"blackstart"` | no |
| <a name="input_project_id"></a> [project\_id](#input\_project\_id) | Google Cloud project ID. | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | Google Cloud region. | `string` | n/a | yes |
| <a name="input_schedule"></a> [schedule](#input\_schedule) | Cloud Scheduler cron expression for scheduling the Cloud Run job. | `string` | `"*/3 * * * *"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_bucket_name"></a> [bucket\_name](#output\_bucket\_name) | n/a |
| <a name="output_job_name"></a> [job\_name](#output\_job\_name) | n/a |
| <a name="output_runtime_service_account_email"></a> [runtime\_service\_account\_email](#output\_runtime\_service\_account\_email) | n/a |
| <a name="output_scheduler_job_name"></a> [scheduler\_job\_name](#output\_scheduler\_job\_name) | n/a |
| <a name="output_workflow_object"></a> [workflow\_object](#output\_workflow\_object) | n/a |
<!-- END_TF_DOCS -->

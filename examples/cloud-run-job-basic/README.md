# Blackstart Cloud Run Job – Basic Example

This example deploys the `cloud-run-job` module with a small workflow YAML file passed directly to
the Cloud Run job environment. It is intended as the minimal starting point for running Blackstart
on Google Cloud with Cloud Scheduler.

The example creates:

- A Cloud Run job and Cloud Scheduler cron job through the `cloud-run-job` module.
- A runtime service account for the Cloud Run job and Cloud Scheduler cron job.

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

The workflow is loaded from [`workflow.yaml`](./workflow.yaml) and passed to the module with:

```hcl
workflow_source = "env"
workflow_yaml   = file("${path.module}/workflow.yaml")
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_google"></a> [google](#requirement\_google) | >= 5.0 |

## Providers

No providers.

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_blackstart_job"></a> [blackstart\_job](#module\_blackstart\_job) | ../../modules/cloud-run-job | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_project_id"></a> [project\_id](#input\_project\_id) | Google Cloud project ID. | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | Google Cloud region. | `string` | n/a | yes |
| <a name="input_vpc_subnetwork"></a> [vpc\_subnetwork](#input\_vpc\_subnetwork) | Direct VPC egress subnetwork name or self link. | `string` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS -->

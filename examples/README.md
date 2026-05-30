# Examples

Runnable examples for the Terraform modules in this repository.

Each example is a root Terraform configuration that sources a submodule from `../modules`. Run
examples from their own directories.

| Example                                        | Description                             |
| ---------------------------------------------- | --------------------------------------- |
| [`cloud-run-job-basic`](./cloud-run-job-basic) | Minimal env-sourced workflow example.   |
| [`cloud-run-job-full`](./cloud-run-job-full)   | GCS workflow, remote registry, and IAM. |

## Usage

```shell
cd examples/cloud-run-job-basic
terraform init
terraform plan
```

The examples create Google Cloud resources and may incur cost. They are intended for demonstration
only and should not be used as-is in a production environment.

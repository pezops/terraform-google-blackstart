# terraform-google-blackstart

Terraform modules for deploying Blackstart on Google Cloud.

This repository is a module collection. It intentionally does not expose a root Terraform module
from the repository root. Consumers should source a specific submodule from `modules/`.

## Modules

| Module                                     | Description           |
| ------------------------------------------ | --------------------- |
| [`cloud-run-job`](./modules/cloud-run-job) | Cloud Run job module. |

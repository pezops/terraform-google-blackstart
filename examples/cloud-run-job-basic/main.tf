variable "project_id" {
  type        = string
  description = "Google Cloud project ID."
}

variable "region" {
  type        = string
  description = "Google Cloud region."
}

variable "vpc_subnetwork" {
  type        = string
  description = "Direct VPC egress subnetwork name or self link."
}

provider "google" {
  project = var.project_id
  region  = var.region
}

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0"
    }
  }
}

module "blackstart_job" {
  source = "../../modules/cloud-run-job"

  project_id = var.project_id
  region     = var.region

  # The ghcr.io registry cannot be used in Cloud Run, currently. A Google Artifact Registry or
  # Docker Hub registry is required.
  image = "ghcr.io/pezops/blackstart:v0.1.13"

  schedule = "0 * * * *"

  vpc_subnetwork = var.vpc_subnetwork

  workflow_source = "env"
  workflow_yaml   = file("${path.module}/workflow.yaml")
}

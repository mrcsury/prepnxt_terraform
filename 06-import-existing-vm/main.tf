terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

variable "project_id" {
  description = "Your Google Cloud project ID"
  type        = string
  default     = "project-5d14303c-195f-4cf8-8be"
}

variable "region" {
  description = "Google Cloud region"
  type        = string
  default     = "asia-south1"
}

variable "zone" {
  description = "Zone where the existing VM runs"
  type        = string
  default     = "asia-south1-a"
}

import {
  to = google_compute_instance.imported
  id = "projects/${var.project_id}/zones/${var.zone}/instances/remote-state-practice-vm"
}

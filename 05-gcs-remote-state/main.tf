terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }

  # To migrate state to GCS, uncomment this block after commenting out
  # the local backend in additional.tf, then run `terraform init -migrate-state`.
  # backend "gcs" {
  #   bucket = "project-5d14303c-195f-4cf8-8be-tfstate-task5"
  #   prefix = "task5/terraform/state"
  # }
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
  description = "Google Cloud region for the storage bucket"
  type        = string
  default     = "asia-south1"
}

variable "zone" {
  description = "Google Cloud zone for the VM"
  type        = string
  default     = "asia-south1-a"
}

resource "google_compute_instance" "practice" {
  name         = "remote-state-practice-vm"
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }
}

resource "google_storage_bucket" "terraform_state" {
  name                        = "project-5d14303c-195f-4cf8-8be-tfstate-task5"
  location                    = var.region
  uniform_bucket_level_access = true
  force_destroy               = true

  versioning {
    enabled = true
  }
}







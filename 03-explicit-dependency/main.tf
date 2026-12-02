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
  description = "Google Cloud region for this exercise"
  type        = string
  default     = "asia-south1"
}

variable "zone" {
  description = "Google Cloud zone for the VM"
  type        = string
  default     = "asia-south1-a"
}

resource "google_compute_instance" "prerequisite" {
  name         = "dependency-practice-vm"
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

resource "google_storage_bucket" "practice" {
  name                        = "${var.project_id}-task3-bucket"
  location                    = var.region
  uniform_bucket_level_access = true

  depends_on = [google_compute_instance.prerequisite]
}

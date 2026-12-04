terraform {
  required_version = ">= 1.17.2, < 2.0.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.12"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

variable "project_id" {
  description = "Google Cloud project ID that owns the network and VM"
  type        = string
  default     = "project-5d14303c-195f-4cf8-8be"
}

variable "region" {
  description = "Google Cloud region for the subnet"
  type        = string
  default     = "asia-south1"
}

variable "zone" {
  description = "Google Cloud zone for the VM; it must be in the selected region"
  type        = string
  default     = "asia-south1-a"
}

variable "subnet_cidr" {
  description = "IPv4 CIDR range allocated to the subnet"
  type        = string
  default     = "10.10.0.0/24"

  validation {
    condition     = can(cidrhost(var.subnet_cidr, 0))
    error_message = "subnet_cidr must be a valid IPv4 CIDR range."
  }
}

locals {
  # Change this once to consistently rename the related GCP resources.
  resource_prefix = "prepnxt"

  network_name = "${local.resource_prefix}-custom-vpc"
  subnet_name  = "${local.resource_prefix}-subnet"
  vm_name      = "${local.resource_prefix}-vm"
}

resource "google_compute_network" "vpc" {
  name                    = local.network_name
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "subnet" {
  name                     = local.subnet_name
  region                   = var.region
  network                  = google_compute_network.vpc.id
  ip_cidr_range            = var.subnet_cidr
}

resource "google_compute_instance" "vm" {
  name         = local.vm_name
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {}
  }
}


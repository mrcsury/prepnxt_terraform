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
}

variable "project_id" {
  description = "Your Google Cloud project ID"
  type        = string
  default     = "project-5d14303c-195f-4cf8-8be"
}

variable "region" {
  description = "Google Cloud region for the subnet"
  type        = string
  default     = "asia-south1"
}

variable "network_name" {
  description = "Name of the custom VPC network"
  type        = string
  default     = "prepnxt-custom-vpc"
}

variable "zone" {
  description = "Google Cloud zone for the VM"
  type        = string
  default     = "asia-south1-a"
}

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
  default     = "prepnxt-subnet"
}

variable "subnet_cidr" {
  description = "IPv4 CIDR range allocated to the subnet"
  type        = string
  default     = "10.10.0.0/24"
}

resource "google_compute_network" "vpc" {
  name                    = var.network_name
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "subnet" {
  name          = var.subnet_name
  region        = var.region
  network       = google_compute_network.vpc.id
  ip_cidr_range = var.subnet_cidr
}

resource "google_compute_instance" "vm" {
  name         = "prepnxt-vm"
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

# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "projects/project-5d14303c-195f-4cf8-8be/zones/asia-south1-a/instances/remote-state-practice-vm"
resource "google_compute_instance" "imported" {
  allow_stopping_for_update  = null
  can_ip_forward             = false
  deletion_protection        = false
  description                = null
  desired_status             = null
  enable_display             = false
  hostname                   = null
  key_revocation_action_type = null
  labels                     = {}
  machine_type               = "e2-micro"
  metadata                   = {}
  metadata_startup_script    = null
  name                       = "remote-state-practice-vm"
  project                    = "project-5d14303c-195f-4cf8-8be"
  resource_policies          = []
  tags                       = []
  zone                       = "asia-south1-a"
  boot_disk {
    auto_delete                     = true
    device_name                     = "persistent-disk-0"
    disk_encryption_key_raw         = null # sensitive
    disk_encryption_key_rsa         = null # sensitive
    disk_encryption_service_account = null
    force_attach                    = false
    guest_os_features               = ["VIRTIO_SCSI_MULTIQUEUE", "SEV_CAPABLE", "SEV_SNP_CAPABLE", "SEV_LIVE_MIGRATABLE", "SEV_LIVE_MIGRATABLE_V2", "SNP_SVSM_CAPABLE", "IDPF", "TDX_CAPABLE", "UEFI_COMPATIBLE", "GVNIC"]
    interface                       = null
    mode                            = "READ_WRITE"
    source                          = "https://www.googleapis.com/compute/v1/projects/project-5d14303c-195f-4cf8-8be/zones/asia-south1-a/disks/remote-state-practice-vm"
    initialize_params {
      architecture                = "X86_64"
      enable_confidential_compute = false
      image                       = "https://www.googleapis.com/compute/v1/projects/ubuntu-os-cloud/global/images/ubuntu-2404-noble-amd64-v20261130"
      labels                      = {}
      provisioned_iops            = 0
      provisioned_throughput      = 0
      resource_manager_tags       = {}
      resource_policies           = []
      size                        = 10
      storage_pool                = null
      type                        = "pd-standard"
    }
  }
  network_interface {
    internal_ipv6_prefix_length = 0
    network                     = "https://www.googleapis.com/compute/v1/projects/project-5d14303c-195f-4cf8-8be/global/networks/default"
    network_ip                  = "10.160.0.17"
    nic_type                    = null
    queue_count                 = 0
    stack_type                  = "IPV4_ONLY"
    subnetwork                  = "https://www.googleapis.com/compute/v1/projects/project-5d14303c-195f-4cf8-8be/regions/asia-south1/subnetworks/default"
    subnetwork_project          = "project-5d14303c-195f-4cf8-8be"
    access_config {
      nat_ip                 = "34.100.209.132"
      network_tier           = "PREMIUM"
      public_ptr_domain_name = null
    }
  }
  scheduling {
    automatic_restart           = true
    availability_domain         = 0
    instance_termination_action = null
    min_node_cpus               = 0
    on_host_maintenance         = "MIGRATE"
    preemptible                 = false
    provisioning_model          = "STANDARD"
    termination_time            = null
  }
  shielded_instance_config {
    enable_integrity_monitoring = true
    enable_secure_boot          = false
    enable_vtpm                 = true
  }
}

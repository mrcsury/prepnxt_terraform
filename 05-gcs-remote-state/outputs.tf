output "vm_name" {
  description = "Name of the practice VM"
  value       = google_compute_instance.practice.name
}

output "state_bucket_name" {
  description = "GCS bucket used to store the Terraform state"
  value       = google_storage_bucket.terraform_state.name
}

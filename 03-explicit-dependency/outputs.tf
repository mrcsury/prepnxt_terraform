output "vm_name" {
  description = "Name of the VM that the bucket depends on"
  value       = google_compute_instance.prerequisite.name
}

output "bucket_name" {
  description = "Name of the Cloud Storage bucket"
  value       = google_storage_bucket.practice.name
}

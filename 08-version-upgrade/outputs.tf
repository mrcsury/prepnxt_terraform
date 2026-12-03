output "instance_name" {
  description = "Name of the VM created with the upgraded provider"
  value       = google_compute_instance.version_practice.name
}

output "instance_id" {
  description = "ID of the VM"
  value       = google_compute_instance.version_practice.id
}

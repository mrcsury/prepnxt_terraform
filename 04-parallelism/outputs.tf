output "instance_names" {
  description = "Names of the practice VMs"
  value       = google_compute_instance.practice[*].name
}

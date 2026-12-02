output "instance_names" {
  description = "Names of the three practice instances"
  value       = google_compute_instance.practice[*].name
}

output "instance_zones" {
  description = "Zones where the instances were created"
  value       = google_compute_instance.practice[*].zone
}

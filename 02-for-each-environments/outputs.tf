output "instance_names" {
  description = "VM names keyed by environment"
  value = {
    for environment, instance in google_compute_instance.environment :
    environment => instance.name
  }
}

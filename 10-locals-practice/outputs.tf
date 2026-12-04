output "network_name" {
  description = "Name of the created VPC network"
  value       = google_compute_network.vpc.name
}

output "network_self_link" {
  description = "Self link of the created VPC network"
  value       = google_compute_network.vpc.self_link
}

output "subnet_name" {
  description = "Name of the created subnet"
  value       = google_compute_subnetwork.subnet.name
}

output "subnet_cidr" {
  description = "IPv4 CIDR range allocated to the subnet"
  value       = google_compute_subnetwork.subnet.ip_cidr_range
}

output "vm_name" {
  description = "Name of the VM created in the new subnet"
  value       = google_compute_instance.vm.name
}

output "vm_internal_ip" {
  description = "Internal IP address assigned to the VM"
  value       = google_compute_instance.vm.network_interface[0].network_ip
}

output "vpc_id" {
  description = "VPC ID created by the network module"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs created by the network module"
  value       = module.network.public_subnet_ids
}

output "builder_public_ip" {
  description = "Public IP of the builder EC2 instance"
  value       = var.enable_builder ? module.builder[0].builder_public_ip : null
}

output "builder_public_dns" {
  description = "Public DNS of the builder EC2 instance"
  value       = var.enable_builder ? module.builder[0].builder_public_dns : null
}

output "builder_private_key_path" {
  description = "Path to the generated builder private key"
  value       = var.enable_builder ? module.builder[0].builder_private_key_path : null
  sensitive   = true
}

output "builder_ssh_command" {
  description = "SSH command to connect to the builder instance"
  value       = var.enable_builder ? module.builder[0].builder_ssh_command : null
  sensitive   = true
}

output "jenkins_url" {
  description = "Jenkins URL"
  value       = var.enable_builder ? module.builder[0].jenkins_url : null
}
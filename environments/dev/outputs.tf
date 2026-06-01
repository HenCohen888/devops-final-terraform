output "vpc_id" {
  description = "VPC ID created by the network module"
  value       = module.network.vpc_id
}
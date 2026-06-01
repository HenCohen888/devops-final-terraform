output "vpc_id" {
  description = "ID of the VPC created by the network module"
  value       = aws_vpc.this.id
}
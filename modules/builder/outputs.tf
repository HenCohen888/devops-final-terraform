output "builder_public_ip" {
  description = "Public IP of the builder EC2 instance"
  value       = aws_instance.builder.public_ip
}

output "builder_public_dns" {
  description = "Public DNS of the builder EC2 instance"
  value       = aws_instance.builder.public_dns
}

output "builder_private_key_path" {
  description = "Path to the generated private key"
  value       = local_file.builder_private_key.filename
  sensitive   = true
}

output "builder_ssh_command" {
  description = "SSH command to connect to the builder instance"
  value       = "ssh -i ${local_file.builder_private_key.filename} ubuntu@${aws_instance.builder.public_ip}"
  sensitive   = true
}

output "jenkins_url" {
  description = "Jenkins URL"
  value       = "http://${aws_instance.builder.public_ip}:8080"
}
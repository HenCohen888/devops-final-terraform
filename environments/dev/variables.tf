variable "aws_region" {
  description = "AWS region where the infrastructure will be created"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs"
  type        = list(string)
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to access SSH, Flask and Jenkins"
  type        = string
}

variable "enable_builder" {
  description = "Whether to create the builder EC2 instance"
  type        = bool
  default     = false
}

variable "builder_instance_type" {
  description = "EC2 instance type for the builder server"
  type        = string
  default     = "t2.micro"
}
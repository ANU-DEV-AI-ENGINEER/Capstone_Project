variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "vpc_id" {
  description = "ID of the existing VPC (e.g. vpc-0123456789abcdef0)"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID in the VPC. Leave empty to use the first subnet found."
  type        = string
  default     = ""
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "capstone-ec2"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "Name of an existing EC2 key pair for SSH. Leave empty for none."
  type        = string
  default     = ""
}

variable "associate_public_ip" {
  description = "Give the instance a public IP (subnet must be public)"
  type        = bool
  default     = true
}

variable "ssh_allowed_cidr" {
  description = "CIDR allowed to SSH in. Restrict this to your own IP, e.g. 203.0.113.10/32"
  type        = string
  default     = "0.0.0.0/0"
}

variable "aws_region" {
  type        = string
  description = "AWS Region to use for resources"
  default     = "us-east-1"
}

variable "vpc_cidr_block" {
  type        = string
  description = "CIDR Block for VPC"
  default     = "10.0.0.0/16"
}

variable "vpc_enable_dns_hostnames" {
  type        = bool
  description = "Enables DNS Hostnames resolution on VPC"
  default     = true
}

variable "aws_subnet_public_subnet1_cidr_block" {
  type        = string
  description = "CIDR Block for subnet"
  default     = "10.0.0.0/24"
}

variable "aws_subnet_private_subnet1_cidr_block" {
  type        = string
  description = "CIDR Block for subnet"
  default     = "10.0.1.0/24"
}

variable "public_subnet1_map_public_ip_on_launch" {
  type        = bool
  description = "Enables map public ip on launch"
  default     = true
}

variable "private_subnet1_map_public_ip_on_launch" {
  type        = bool
  description = "Enables map public ip on launch"
  default     = false
}

variable "project" {
  type        = string
  description = "The name of the project"
}

variable "environment" {
  type        = string
  description = "The environment for the deployment (e.g. dev, staging, prod)"
}
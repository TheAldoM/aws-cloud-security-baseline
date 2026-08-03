output "vpc_id" {
  value       = aws_vpc.app.id
  description = "VPC ID"
}

output "public_subnet_id" {
  value       = aws_subnet.public_subnet1.id
  description = "Public Subnet ID"
}

output "private_subnet_id" {
  value       = aws_subnet.private_subnet1.id
  description = "Private Subnet ID"
}
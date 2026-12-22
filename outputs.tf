output "vpc_id_04" {
  description = "The ID of the created VPC"
  value       = aws_vpc.vpc_04.id
}

output "vpc_name_04" {
  description = "The Name tag of the VPC"
  value       = aws_vpc.vpc_04.tags["Name"]
}

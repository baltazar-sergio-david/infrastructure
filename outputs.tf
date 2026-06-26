# Reserved for future Terraform outputs such as VPC and subnet identifiers.

output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.muyu.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = [
    aws_subnet.public-subnet-1.id,
    aws_subnet.public-subnet-2.id
  ]
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = [
    aws_subnet.private-subnet-1.id,
    aws_subnet.private-subnet-2.id
  ]
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.igw.id
}

output "nat_gateway_id" {
  description = "ID of the NAT Gateway"
  value       = aws_nat_gateway.nat.id
}

output "elastic_ip" {
  description = "Elastic IP assigned to the NAT Gateway"
  value       = aws_eip.nat_eip.public_ip
}
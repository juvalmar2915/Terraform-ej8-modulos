output "vpc_id" {
  value = aws_vpc.mikroways_vpc.id
}

output "subnet_ids" {
  value = [aws_subnet.public_subnet_a.id, aws_subnet.public_subnet_b.id]
}

output "public_subnet_a_id" {
  description = "The ID of the first public subnet."
  value       = aws_subnet.public_subnet_a.id
}

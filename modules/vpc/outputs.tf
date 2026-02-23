output "vpc_id" {
    description = "The ID of the created VPC"
    value = aws_vpc.this.id
}


#public subnet ids
output "public_subnet_ids"{
    description = "List of public subnet IDs"
    value = [
        aws_subnet.public_1.id,
        aws_subnet.public_2.id
    ]
}


#private subnet ids
 output "private_subnet_ids" {
    description = "List of private subnet IDs"
    value=[
        aws_subnet.private_1.id,
        aws_subnet.private_2.id
    ]
 }
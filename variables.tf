variable "aws_region"{
    description = "AWS region to deploy resources into (eg. us-east-1)"
    type = string
}


variable "project_name" {
    description = "Name of the project used for tagging AWS resources"
    type = string
  
}

variable "vpc_cidr"{
    description = "CIDR block for the VPC (eg. 10.0.0.0/16)"
    type = string
}

variable "public_subnet_1_cidr" {
    description = "CIDR block for public subnet 1 (eg. 10.0.1.0/24)"
    type = string
}

variable "public_subnet_2_cidr" {
    description = "CIDR block for public subnet 2 (eg. 10.0.2.0/24)"
    type = string
}


variable "private_subnet_1_cidr"{
    description = "CIDR block for private subnet 1 (eg. 10.0.3.0/24)"
    type = string  
}

variable "private_subnet_2_cidr"{
    description = "CIDR block for private subnet 1 (eg. 10.0.4.0/24)"
    type = string  
}


variable "my_ip_cidr" {
    description = "Your personal IP address in CIDR format (eg. 203.0.113.5/32)"
    type = string
}


variable "ami_id" {
    description = "AMI ID for the EC2 instance (region-specific)"
    type = string
}

variable "instance_type" {
    description = "EC2 instance type (eg. t2.micro)"
    type = string
}

variable "key_name"{
    description = "Name of an existing EC2 key pair for SSH access"
    type = string
}
variable "project_name"{
  description = "Name of the project used for tagging AWS resource"
  type = string
}

variable "vpc_cidr"{
  description = "CIDR blcok for the VPC (eg. 10.0.0.0/16)"
  type = string
}

# Public Subnet CIDRs
variable "public_subnet_1_cidr" {
  description = "CIDR block for public subnet 1 (eg. 10.0.1.0/24)"
  type = string
}

variable "public_subnet_2_cidr" {
  description = "CIDR block for public subnet 2 (eg. 10.0.2.0/24)"
  type = string
}


# Private Subnet CIDRs
variable "private_subnet_1_cidr" {
  description = "CIDR block for private subnet 1 (eg. 10.0.3.0/24)"
  type = string
}

variable "private_subnet_2_cidr" {
  description = "CIDR block for private subnet 2 (eg. 10.0.4.0/24)"
  type = string
}
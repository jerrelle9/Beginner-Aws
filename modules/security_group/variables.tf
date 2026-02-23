variable "vpc_id" {
    description = "The ID of the VPC where the security group will be created"
    type = string
}

# personal IP 
variable "my_ip_cidr"{
    description = "Your personal IP address in CIDR format (eg. 203.0.113.5/32)"
    type = string
}

#project name
variable "project_name" {
    description = "Name of the prooject used for AWS tagging"
    type = string
  
}
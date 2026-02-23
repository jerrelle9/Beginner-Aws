variable "ami_id"{
    description = "The AMI ID to use for the EC2 instance (region-specific)"
    type = string
}

#instance type
variable "instance_type" {
    description = "EC2 instance type (eg t2.micro for free tier)"
    type = string
}

variable "key_name"{
    description = "Subnet ID where the EC2 instance will be launched"
    type = string
}

variable "subnet_id"{
    description = "Subnet ID where the EC2 instance will be launched"
    type = string
}

variable "security_group_id" {
  description = "Security group ID to attach to the EC2 instance"
  type = string
}

variable "project_name" {
  description = "Name of the project use for tagging AWS resources"
  type = string
}
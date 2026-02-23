provider "aws" {
    region = var.aws_region
}

module "vpc"{
    source = "./modules/vpc"

    project_name = var.project_name
    vpc_cidr = var.vpc_cidr
    public_subnet_1_cidr = var.public_subnet_1_cidr
    public_subnet_2_cidr = var.public_subnet_2_cidr
    private_subnet_1_cidr = var.private_subnet_1_cidr
    private_subnet_2_cidr = var.private_subnet_2_cidr
}

module "security_group"{
    source = "./modules/security_group"

    project_name = var.project_name
    vpc_id = module.vpc.vpc_id
    my_ip_cidr = var.my_ip_cidr
}


module "ec2" {
    source = "./modules/ec2"

    project_name = var.project_name
    ami_id = var.ami_id
    instance_type = var.instance_type
    key_name = var.key_name
    subnet_id = module.vpc.public_subnet_ids[0]
    security_group_id = module.security_group.security_group_id
  
}


module "s3" {
    source = "./modules/s3"

    bucket_name = "${var.project_name}-bucket-2026"
  
}
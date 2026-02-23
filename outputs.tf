output "ec2_public_ip"{
    description = "Public IP address of the EC2 instance"
    value = module.ec2.public_ip
}

output "website_url"{
    description = "URL to access the Nginx web server"
    value = "https://${module.ec2.public_ip}"
}


output "s3_bucket_name"{
    description = "Name of the S3 bucket"
    value = module.s3.bucket_name
}
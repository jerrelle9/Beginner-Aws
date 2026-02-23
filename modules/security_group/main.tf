resource "aws_security_group" "this" {
    name = "${var.project_name}-sg"
    description = "Security group for EC2 instance"
    vpc_id = var.vpc_id

    #http port
    ingress{
        description = "Allow HTTP traffic"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    #SSH port
    ingress{
        description = "Allow SSH from my IP only"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = [var.my_ip_cidr]
    }

    egress{
        description = "Allow outbound traffic"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags={
        Name = "${var.project_name}-sg"
    }
}
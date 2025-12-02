provider "aws" {
    region = var.region
}

locals {
    env = terraform.workspace
}

# vpc
resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr[local.env]

    tags = {
        Name = "vpc-${local.env}"
    }
}

resource "aws_subnet" "public" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.subnet.cidr[local.env]

    tags = {
        Name = "subnet-${local.env}"
    }
}

# ec2
resource "aws_instance" "web" {
    ami = var.ami
    instance_type = var.instance_type
    subnet_id = aws_subnet.public.id

    tags = {
        Name = "web-${local.env}"
    }
}

# s3
resource "aws_s3_bucket" "bucket" {
    bucket = "tf-ws-demo-${local.env}"

    tags = {
        Environment = local.env
    }
}
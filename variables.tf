variable "region" {
    default = "us-east-1"
}

variable "ami" {
    default = ""
}

variable "instance_type" {
    default = "t2.micro"
}

variable "vpc_cidr" {
    type = map(string)
    default = {
        dev = "10.0.0.0/16"
        prod = "10.1.0.0/16"
    }
}

variable "subnet_cidr" {
    type = map(string)
    default = {
      "dev" = "10.0.1.0/24"
      prod = "10.1.1.0/24"
    }
}
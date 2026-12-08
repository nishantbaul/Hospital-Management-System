variable "aws_region" {
  default = "ap-south-1"
}

variable "instance-type" {
  default = "t2.micro"
}

variable "ami_id" {
  description = "valid ubuntu AMI ID for your selected region"
  type = string
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name "
  type = string
}
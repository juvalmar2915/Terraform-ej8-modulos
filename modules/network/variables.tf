variable "aws_region" {
  description = "The AWS region to create resources in."
  type        = string
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}



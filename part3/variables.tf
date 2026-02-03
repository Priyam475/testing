variable "aws_region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "ubuntu_ami" {
  # This is the Ubuntu 22.04 ID for Mumbai we used before
  default = "ami-03bb6d83c60fc5f7c"
}

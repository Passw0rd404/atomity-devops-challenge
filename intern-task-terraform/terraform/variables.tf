variable "environment" {
  type    = string
  default = "prod"
}
variable "region" {
  type    = string
  default = "us-east-1"
}
variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
variable "subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}
variable "instance_type" {
  type    = string
  default = "t3.micro"
}
# Placeholder: use a real Ubuntu 24.04 amd64 AMI before any real apply
variable "ami_id" {
  type    = string
  default = "ami-0123456789abcdef0"
}

# Pass at run time with -var
variable "ssh_public_key" { type = string }
variable "ssh_cidr" {
  type    = string
  default = null
}
variable "ssh_from_my_ip" {
  type    = bool
  default = false

  validation {
    condition     = var.ssh_from_my_ip || var.ssh_cidr != null
    error_message = "Set ssh_from_my_ip=true, ssh_cidr=x.x.x.x/32, or both."
  }
}

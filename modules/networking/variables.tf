variable "tag" {
  type = map(string)
  description = "Tags for the resources"
}
#10.1.0.0/16
variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "List of CIDR blocks for public subnets"
}
variable "private_subnet_cidrs" {
  type        = list(string)
  description = "List of CIDR blocks for private subnets"
}

variable "ec2_key_name" {
  type        = string
  description = "Name of the EC2 key pair for SSH access"
}
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.medium"
}

variable "key_name" {
  description = "Existing EC2 key pair name"
  type        = string
}

variable "s3_bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
}

variable "ssh_cidr" {
  description = "Administrator public IPv4 address with /32"
  type        = string

  validation {
    condition     = can(cidrhost(var.ssh_cidr, 0)) && can(regex("/32$", var.ssh_cidr))
    error_message = "Use your administrator IP in /32 format."
  }
}

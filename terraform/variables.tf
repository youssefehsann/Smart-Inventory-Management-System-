variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance size"
  type        = string
  default     = "t3.medium"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name for SSH"
  type        = string
}

variable "s3_bucket_name" {
  description = "Globally unique S3 bucket name for reports/backups"
  type        = string
  default     = "smart-inventory-student-storage-2026"
}

variable "ssh_cidr" {
  description = "CIDR allowed for SSH, Grafana, and Prometheus (set to YOUR_IP/32 for security)"
  type        = string
  default     = "0.0.0.0/0"
}

output "app_server_public_ip" {
  description = "EC2 public IP"
  value       = aws_instance.app_server.public_ip
}

output "app_url" {
  description = "Smart Inventory application URL"
  value       = "http://${aws_instance.app_server.public_ip}"
}

output "s3_bucket_name" {
  description = "S3 storage bucket"
  value       = aws_s3_bucket.storage.bucket
}

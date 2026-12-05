output "app_server_public_ip" {
  description = "Public IP of the Smart Inventory EC2 server"
  value       = aws_instance.app_server.public_ip
}

output "app_url" {
  description = "Web application URL"
  value       = "http://${aws_instance.app_server.public_ip}"
}

output "grafana_url" {
  description = "Grafana dashboard URL"
  value       = "http://${aws_instance.app_server.public_ip}:3000"
}

output "s3_bucket_name" {
  description = "S3 bucket name for reports/backups"
  value       = aws_s3_bucket.storage.bucket
}

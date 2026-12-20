output "instance_id" {
  description = "EpicBook EC2 instance ID"
  value       = aws_instance.app.id
}

output "public_ip" {
  description = "EC2 public IPv4 address"
  value       = aws_instance.app.public_ip
}

output "website_url" {
  description = "HTTP URL after Ansible configures Nginx and EpicBook"
  value       = "http://${aws_instance.app.public_ip}"
}

output "ssh_command" {
  description = "SSH from your controller using the existing private key"
  value       = "ssh -i ${pathexpand(replace(var.ssh_public_key_path, ".pub", ""))} ubuntu@${aws_instance.app.public_ip}"
}

output "database_name" {
  description = "Initial MySQL database name"
  value       = aws_db_instance.database.db_name
}

output "database_endpoint" {
  description = "Private RDS MySQL hostname and port; reachable from EC2, not the internet"
  value       = aws_db_instance.database.endpoint
}

output "database_host" {
  description = "Private RDS MySQL hostname for application configuration"
  value       = aws_db_instance.database.address
}

output "database_port" {
  description = "MySQL port"
  value       = aws_db_instance.database.port
}

output "database_master_username" {
  description = "RDS administrative username; create a separate least-privilege app user later"
  value       = aws_db_instance.database.username
}

output "database_master_secret_arn" {
  description = "Secrets Manager ARN holding the RDS admin password; not the password itself"
  value       = aws_db_instance.database.master_user_secret[0].secret_arn
}

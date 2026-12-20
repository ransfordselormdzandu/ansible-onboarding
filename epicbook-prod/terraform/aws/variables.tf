variable "aws_region" {
  description = "AWS region for EpicBook"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "Small EC2 instance for this learning lab"
  type        = string
  default     = "t3.micro"
}

variable "controller_public_ip" {
  description = "Your current public IPv4 address with /32 for SSH"
  type        = string

  validation {
    condition     = can(cidrhost(var.controller_public_ip, 0)) && endswith(var.controller_public_ip, "/32")
    error_message = "Provide your controller IPv4 address in /32 CIDR format."
  }
}

variable "ssh_public_key_path" {
  description = "Path to existing ED25519 SSH public key"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "project_name" {
  description = "Resource naming prefix"
  type        = string
  default     = "epicbook"
}

variable "db_name" {
  description = "Initial database created in RDS"
  type        = string
  default     = "bookstore"
}

variable "db_master_username" {
  description = "RDS administrator username (password managed by AWS Secrets Manager)"
  type        = string
  default     = "epicbook_admin"
}

variable "db_instance_class" {
  description = "Small single-AZ RDS MySQL instance; check regional availability and cost"
  type        = string
  default     = "db.t3.micro"
}

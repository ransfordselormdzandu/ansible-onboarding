variable "aws_region" {
  type = string

  default = "us-east-1"
}

variable "instance_type" {
  type = string

  default = "t3.micro"
}

variable "ssh_public_key_path" {
  type = string

  default = "~/.ssh/id_ed25519.pub"
}

variable "ssh_source_cidr" {
  type        = string
  description = "Current controller ip address/32"
  default     = "154.161.117.147/32"

  validation {
    condition     = can(cidrhost(var.ssh_source_cidr, 0)) && endswith(var.ssh_source_cidr, "/32")
    error_message = "Use a valid public IPv4 /32 CIDR."
  }
}

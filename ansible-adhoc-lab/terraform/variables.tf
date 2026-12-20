variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "controller_public_ip" {
  description = "Controller public IP in /32 format"
  type        = string
}

variable "ssh_public_key_path" {
  description = "SSH public key path"
  type        = string
}

variable "vm_roles" {
  description = "Ansible managed node roles"
  type        = list(string)
  default     = ["web1", "web2", "app1", "db1"]
}

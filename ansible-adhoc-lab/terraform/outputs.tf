output "public_ips" {
  description = "Public IP addresses of Ansible managed nodes"

  value = {
    for role, instance in aws_instance.managed_nodes :
    role => instance.public_ip
  }
}

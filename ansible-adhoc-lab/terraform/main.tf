# Latest official Ubuntu 24.04 LTS AMI
data "aws_ssm_parameter" "ubuntu_ami" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

# VPC
resource "aws_vpc" "ansible" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "vpc-ansible-adhoc-lab"
  }
}

# Public Subnet
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.ansible.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true

  availability_zone = "us-east-1a"

  tags = {
    Name = "subnet-ansible-adhoc-lab"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "ansible" {
  vpc_id = aws_vpc.ansible.id

  tags = {
    Name = "igw-ansible-adhoc-lab"
  }
}

# Public Route Table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.ansible.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ansible.id
  }

  tags = {
    Name = "rt-ansible-adhoc-lab"
  }
}

# Route Table Association
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# Security Group
resource "aws_security_group" "ansible" {
  name        = "ansible-adhoc-lab-sg"
  description = "Security group for Ansible managed nodes"
  vpc_id      = aws_vpc.ansible.id

  tags = {
    Name = "sg-ansible-adhoc-lab"
  }
}

# SSH access from controller only
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.ansible.id
  description       = "SSH from Ansible controller"

  cidr_ipv4   = var.controller_public_ip
  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
}

# HTTP access
resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.ansible.id
  description       = "HTTP access"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
}


# Outbound access
resource "aws_vpc_security_group_egress_rule" "outbound" {
  security_group_id = aws_security_group.ansible.id
  description       = "Allow outbound traffic"

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"
}

# AWS Key Pair
resource "aws_key_pair" "ansible" {
  key_name   = "ansible-adhoc-key"
  public_key = file(pathexpand(var.ssh_public_key_path))

  tags = {
    Name = "ansible-adhoc-key"
  }
}

# EC2 Managed Nodes
resource "aws_instance" "managed_nodes" {
  for_each = toset(var.vm_roles)

  ami                         = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.ansible.id]
  associate_public_ip_address = true
  key_name                    = aws_key_pair.ansible.key_name

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name = each.key
    Role = each.key
  }

  depends_on = [
    aws_route_table_association.public
  ]
}

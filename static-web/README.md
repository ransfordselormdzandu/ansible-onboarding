# Multi-Play Ansible Static Website Deployment

## Project Overview

This project demonstrates how to automate the installation, deployment, and verification of a static website using Ansible.

I used Terraform to provision AWS EC2 instances and Ansible to configure two Ubuntu web servers named `web1` and `web2`.

I created an Ansible playbook named `site.yml` containing three plays:

1. **Install and Configure Nginx:** Update the APT package cache, install Nginx, and ensure the service is started and enabled.
2. **Deploy the Static Website:** Copy `files/index.html` from the Ansible controller to `/var/www/html/index.html` on both web servers. A handler reloads Nginx when the website file changes.
3. **Verify Both Websites:** Send HTTP GET requests from the Ansible controller to both servers and verify that each returns HTTP status code `200`.

The objective was to deploy the same website consistently across multiple servers using automation instead of manually configuring each server.

## Environment

- **Cloud platform:** Amazon Web Services (AWS)
- **AWS region:** us-east-1 (Northern Virginia)
- **Operating system:** Ubuntu 24.04 LTS
- **Ansible controller:** Local Ubuntu workstation
- **Number of managed servers:** 2 web servers (`web1` and `web2`)
- **Web server:** Nginx
- **Infrastructure provisioning:** Terraform
- **Configuration management:** Ansible
- **Connection method:** SSH using an ED25519 key pair

## How to Run the Playbook

First, navigate to the project directory:

```bash
cd ~/ansible-onboarding/static-web
```

Activate the Python virtual environment:

```bash
source ~/ansible-onboarding/.venv/bin/activate
```

Verify connectivity to the web servers:

```bash
ansible web -i inventory.ini -m ping
```

Check the playbook syntax:

```bash
ansible-playbook -i inventory.ini site.yml --syntax-check
```

Execute the complete playbook:

```bash
ansible-playbook -i inventory.ini site.yml
```

The playbook installs and configures Nginx, deploys the website to both servers, and verifies the HTTP responses.

## Issue Faced and Solution

One issue I encountered was an SSH connection timeout when attempting to connect to my AWS EC2 instances using Ansible.

The error message was:

```text
Failed to connect to the host via ssh:
connect to host port 22: Connection timed out
```

The troubleshooting involved checking my controller's public IP address, reviewing the AWS Security Group rules, and confirming that the EC2 public IP addresses matched those in my Ansible inventory.

Because SSH access was restricted to the controller's public IP using `/32`, a change in my public IP could prevent Ansible from connecting.

I learned to verify the controller's current public IP and update the Terraform Security Group configuration when necessary.

I also encountered a Terraform deployment error because the selected EC2 instance type was unsupported in the initially selected Availability Zone. I addressed this by configuring a supported Availability Zone.

## What I Learned

This assignment helped me understand how Ansible can automate repetitive configuration tasks across multiple servers.

I learned how to:

- Use Terraform to provision AWS infrastructure.
- Organize managed servers into inventory groups.
- Connect to EC2 instances securely using SSH.
- Write YAML playbooks containing multiple plays.
- Use fully qualified Ansible module names.
- Install packages and manage services using Ansible.
- Deploy website files with the `ansible.builtin.copy` module.
- Use handlers to reload services only when changes occur.
- Verify website availability using `ansible.builtin.uri` and `ansible.builtin.assert`.

I also gained a better understanding of idempotency, where running the same playbook repeatedly should not cause unnecessary changes when the desired configuration is already in place.

## Why Installation and Deployment Are Separate

Installing Nginx and deploying website content are handled in separate plays because they perform different responsibilities.

The first play prepares the servers by installing and starting Nginx, while the second play deploys the website files.

Separating these activities makes the playbook easier to understand, maintain, troubleshoot, and update.

For example, I can update the website content without changing the Nginx installation tasks.

This approach also makes the automation more organized and reusable.

## Benefit of the Ansible Copy Module

One benefit of using the `ansible.builtin.copy` module instead of cloning the website directly from Git on every managed server is **consistency**.

The `copy` module transfers the same website file from the Ansible controller to each managed server, ensuring that both web servers receive the intended content.

It also eliminates the need to install Git or configure repository access on every managed server.

Additionally, Ansible detects changes to the file, allowing the Nginx reload handler to run only when necessary.

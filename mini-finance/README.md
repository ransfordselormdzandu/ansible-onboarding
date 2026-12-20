# Mini Finance Deployment Using Terraform and Ansible on AWS

## 1. Project Overview

This project demonstrates how to automate cloud infrastructure provisioning and application deployment using **Terraform and Ansible**.

Terraform was used to provision an Ubuntu EC2 instance and its supporting networking resources on Amazon Web Services (AWS). Ansible was used to configure the server, install Nginx, and deploy the Mini Finance static website.

The project demonstrates the separation of infrastructure provisioning from server configuration and application deployment.

## 2. Project Objectives

The objectives of this project are to:

- Provision AWS infrastructure using Terraform.
- Deploy an Ubuntu Linux EC2 instance.
- Configure secure SSH and HTTP access.
- Establish passwordless SSH authentication.
- Install and configure Nginx using Ansible.
- Deploy the Mini Finance website from GitHub.
- Verify that the website returns HTTP status code 200.
- Demonstrate Infrastructure as Code (IaC) and configuration management.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| AWS | Cloud infrastructure provider |
| Terraform | Infrastructure provisioning |
| Ansible | Server configuration and application deployment |
| Amazon EC2 | Hosting the Ubuntu server |
| Ubuntu Linux | Server operating system |
| Nginx | Web server |
| Git | Source code management |
| rsync | Website file synchronization |
| SSH | Secure remote server access |

## 4. AWS Infrastructure Provisioned

Terraform was used to provision the following AWS resources:

- **Virtual Private Cloud (VPC):** Provides an isolated network environment.
- **Public Subnet:** Hosts the EC2 instance.
- **Internet Gateway:** Enables internet connectivity.
- **Route Table:** Routes internet traffic through the Internet Gateway.
- **Security Group:** Controls inbound and outbound traffic.
- **EC2 Instance:** Ubuntu Linux server hosting the Mini Finance application.
- **Public IP Address:** Enables SSH access and public website access.

### Security Configuration

The EC2 security group was configured with:

- **SSH (Port 22):** Restricted to the administrator's public IP address.
- **HTTP (Port 80):** Accessible from anywhere (`0.0.0.0/0`).

SSH key authentication was configured to enable secure passwordless access.

## 5. Ansible Deployment Workflow

Ansible was used to automate server configuration and application deployment through a playbook named `site.yml`.

The playbook contains three separate plays.

### Play 1: Install and Configure Nginx

The first play performs the following tasks:

- Updates the Ubuntu package cache.
- Installs Nginx, Git, and rsync.
- Starts the Nginx service.
- Enables Nginx to start automatically after a server reboot.

### Play 2: Deploy the Mini Finance Website

The second play performs the following tasks:

- Clones the Mini Finance application from GitHub.
- Stores the application files in `/opt/mini-finance/`.
- Synchronizes the website files into `/var/www/html/` using `ansible.posix.synchronize`.
- Sets the appropriate file ownership to `www-data:www-data`.
- Reloads Nginx when deployed content changes.

### Play 3: Verify Application Deployment

The third play runs from the Ansible controller and:

- Sends an HTTP request to the EC2 instance's public IP address.
- Checks that the website returns HTTP status code `200`.
- Uses the Ansible `assert` module to verify successful deployment.

## 6. Deployment Verification

The deployment is verified using the following methods.

**SSH Connectivity**

```bash
ssh -i ~/.ssh/id_ed25519 ubuntu@<PUBLIC_IP> "hostname"
```

**Ansible Connectivity**

```bash
ansible web -i inventory.ini -m ping
```

Expected result: `SUCCESS` and `pong`.

**Ansible Playbook Execution**

```bash
ansible-playbook -i inventory.ini site.yml
```

A successful execution should show:

- `failed=0`
- `unreachable=0`
- HTTP status code `200`

**Browser Verification**

The deployed application can be accessed using:

```text
http://<PUBLIC_IP>
```

The website should load successfully with its content and styling displayed correctly.

## 7. Challenges Encountered and Solutions

### Challenge 1: Azure Resource Deployment Restrictions

The assignment initially required deploying the Mini Finance application on Microsoft Azure.

However, Azure subscription restrictions prevented the deployment of the required virtual machine sizes in several regions. Attempts to use alternative regions also encountered resource deployment restrictions.

**Solution:**

I adapted the infrastructure configuration to AWS using the Terraform AWS provider. This allowed me to continue practicing infrastructure provisioning and configuration management using Terraform and Ansible.

### Challenge 2: Terraform Configuration Errors

During AWS infrastructure configuration, Terraform reported syntax errors caused by incorrect semicolons and block formatting.

**Solution:**

I corrected the Terraform configuration syntax, formatted the files using `terraform fmt`, and validated the configuration using `terraform validate` before successfully provisioning the infrastructure.

### Challenge 3: GitHub Repository Access

During the Ansible deployment, the Git clone task stalled because the repository URL provided in the assignment was not accessible.

**Solution:**

I investigated the repository URL and identified an alternative Mini Finance repository:

```text
https://github.com/pravinmishraaws/mini_finance.git
```

The Ansible playbook was updated to use the alternative repository URL, subject to confirming repository accessibility.

## 8. Key Learning Outcomes

Through this project, I learned how to:

- Provision cloud infrastructure using Terraform.
- Configure AWS networking and security groups.
- Deploy and access Ubuntu EC2 instances securely.
- Use SSH keys for passwordless authentication.
- Configure Ansible inventories and test connectivity.
- Write multi-play Ansible playbooks.
- Automate Nginx installation and service management.
- Deploy static websites using Git and rsync.
- Verify application availability using Ansible.
- Troubleshoot Terraform syntax errors, cloud restrictions, and Git repository access issues.

Most importantly, I gained practical experience understanding how **Terraform and Ansible complement each other**.

Terraform manages the infrastructure, while Ansible manages server configuration and application deployment.

## 9. Real-World Application

This workflow can be used by DevOps teams to deploy web applications across development, testing, and production environments.

For example, a company can use Terraform to provision cloud servers and networking infrastructure, while Ansible automatically installs dependencies, configures web servers, and deploys applications.

This approach improves consistency, reduces manual configuration errors, and makes deployments repeatable.

## 10. Conclusion

This project demonstrates how Terraform and Ansible can work together to automate infrastructure provisioning and application deployment.

By combining AWS, Terraform, Ansible, Nginx, Git, and rsync, I gained hands-on experience with Infrastructure as Code, configuration management, deployment automation, and troubleshooting.

The project reinforces the importance of building repeatable, secure, and maintainable cloud deployment workflows.

# Terraform + Ansible AWS Web Infrastructure Project

## 📌 Project Overview

This project demonstrates how to provision and configure a production-style web infrastructure on AWS using:

- **Terraform** → Infrastructure provisioning (Infrastructure as Code)
- **Ansible** → Server configuration and application deployment
- **Docker** → Containerized web application deployment
- **AWS ALB** → Load balancing across multiple EC2 instances

The entire setup is automated — no manual AWS console configuration.

---

## 📁 Infrastructure Structure

```text
terraform-infrastructure/
│
├── modules/
│   ├── alb/
│   ├── ec2/
│   ├── security/
│   └── vpc/
│
├── main.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
└── .terraform.lock.hcl

ansible/
│
├── deploy.yml
└── inventory
```
## 🏗️ Architecture

The infrastructure includes:

- Custom VPC
- Public Subnets in multiple Availability Zones
- Internet Gateway & Route Tables
- Security Groups (ALB → EC2 controlled access)
- 2 EC2 instances (Amazon Linux 2023)
- Application Load Balancer
- Target Group with Health Checks
- Docker-based Nginx deployment via Ansible

Traffic Flow:

User → ALB → Target Group → EC2 (Docker container running Nginx)

---

## 🛠️ Tools & Technologies Used

- AWS (EC2, VPC, ALB)
- Terraform
- Ansible
- Docker
- Amazon Linux 2023
- Git & GitHub

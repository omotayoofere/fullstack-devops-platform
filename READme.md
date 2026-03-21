# 🚀 Full Stack DevOps Project

This repository contains a full-stack application along with the infrastructure and automation required to run it in Azure.

## 📁 Project Structure

* `/app` → Contains the application code:

  * Node.js backend
  * Java backend
  * Frontend client

* `/terraform` → Contains Terraform code used to provision Azure infrastructure (VNet, VMs, Application Gateway, Key Vault, etc.)

* `/ansible` → Contains Ansible playbooks used to configure servers and prepare them to run the application

---

## 🧩 Overview

* **Application (Node, Java, Client):** The core services that make up the platform
* **Terraform:** Used to create all required cloud infrastructure
* **Ansible:** Used to configure the provisioned servers and install dependencies (e.g., Docker)

---

## ⚙️ How It Fits Together

1. Terraform provisions the infrastructure in Azure
2. Ansible configures the virtual machines
3. The application services are deployed and run on the configured servers

---

Each directory contains its own README with more detailed instructions.

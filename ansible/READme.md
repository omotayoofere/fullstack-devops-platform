# Ansible Playbook for Setup and Installation of Docker on servers 

This Ansible project automates the installation and setup of Docker on target Linux hosts.

It is organized using **roles** for better maintainability:
- `common` role: Installs essential system packages and configures basic environment.
- `docker` role: Installs and configures Docker on the target machines.

## 📁 Project Structure

```bash
.
├── inventory/
│   └── inventory.ini
├── playbook.yml
├── README.md
└── roles/
    ├── common/
    │   ├── defaults/
    │   │   └── main.yml
    │   └── tasks/
    │       └── main.yml          # Installs nano, curl, gpg, ca-certificates, etc.
    └── docker/
        ├── defaults/
        │   └── main.yml          # Defines docker_packages, docker_apt_signing_key, etc.
        ├── handlers/
        │   └── main.yml          # Contains handlers (e.g. restart Docker)
        └── tasks/
            └── main.yml          # Main Docker installation and configuration tasks
```
---

## ⚙️ Prerequisites

Before using this project, ensure the following tools, access, and permissions are correctly configured on your Linux environment.

* **Ansible** >= 2.9 is required to run playbooks and manage target servers.
  * Install Ansible on Linux (Ubuntu example):
    ```bash
    sudo apt update
    sudo apt install ansible -y
    ```
  * Verify installation:
    ```bash
    ansible --version
    ```
* SSH access to target servers.
  * Ensure your user has permission to connect via SSH.
  * Example: `ssh adminuser@<target_server_ip>`
* SSH private key for authentication.
  * Default path: `~/.ssh/id_ed25519`
  * Ensure proper permissions:
    ```bash
    chmod 600 ~/.ssh/id_ed25519
    ```
* Proper entries in the `inventory/inventory.ini` file.
  * Define all target servers and variables, e.g.:

    ```ini
    [all:vars]
    ansible_user={{ ansible_user }}
    ansible_ssh_private_key_file={{ ansible_ssh_private_key_file }}
    ansible_ssh_common_args='-o ProxyJump={{ jump_host }} -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null'

    [servers]
    server1 ansible_host={{ ansible_host }}
    ```
* Python installed on target servers.
  * Usually pre-installed on most Linux distributions.
  * Required for Ansible modules to work properly.
* Optional: [Ansible Vault](https://docs.ansible.com/ansible/latest/user_guide/vault.html) for securing sensitive variables such as:
  * Jump host IPs
  * SSH usernames
  * Private keys
  * Example usage:
    ```bash
    ansible-vault encrypt vault.yml
    ansible-playbook playbook.yml --vault-password-file ~/.ansible_vault_pass
    ```
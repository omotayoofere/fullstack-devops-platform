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
    server1 ansible_host={{ ansible_host_one }}
    server2 ansible_host={{ ansible_host_two }}
    ```
* Python installed on target servers.
  * Usually pre-installed on most Linux distributions.
  * Required for Ansible modules to work properly.

* Secrets Management – Ansible Vault (Development Approach)
  ---

  [Ansible Vault](https://docs.ansible.com/ansible/latest/user_guide/vault.html) for securing sensitive variables such as:
    * Jump host IPs
    * SSH usernames
    * Private keys


  Create ansible vault locally:
    ```bash
    mkdir -p ~/.ansible
    echo "your-super-secret-vault-password" > ~/.ansible/vault_pass.txt
    chmod 600 ~/.ansible/vault_pass.txt
    ```
    Run the ansible command using a password file:
    ```bash
    ansible-playbook -i inventory/inventory.ini playbook.yml --vault-password-file=~/.ansible/vault_pass.txt
    ```
  
  Set the vault secret file as an environment variable:
    ```bash
    export ANSIBLE_VAULT_PASSWORD_FILE=~/.ansible/vault_pass.txt
    ansible-playbook -i inventory/inventory.ini playbook.yml
    ```

* Secrets Management – Azure Key Vault (Enterprise Approach)
  ---

  Fetch sensitive variables (such as `ansible_user`, `ansible_ssh_private_key_file`, `jump_host`, and public IPs) **dynamically at runtime** from **Azure Key Vault** instead of storing them in Ansible Vault or plain text files.

  ### How It Works

- Secrets are stored centrally in Azure Key Vault.
- Ansible uses the `azure_keyvault_secret` lookup plugin to retrieve them during playbook execution.
- Authentication is performed using **Azure Managed Identity**  or a Service Principal.

  ### Setup

  1. **Create Azure Key Vault**
    - Provision a Key Vault in your Azure tenant.
    - Add secrets with clear names, for example:
      - `ansible_user`
      - `ansible_ssh_private_key_file`
      - `jump-host`
      - `ansible_host_one`
      - `ansible_host_two`

  2. **Grant Permissions**
    - Use a **User-Assigned Managed Identity** (preferred) or System-Assigned Managed Identity.
    - Assign the **Key Vault Secrets User** role (or `get` + `list` permissions) to the identity.

  3. **Install Required Collection**

      ```bash
      ansible-galaxy collection install azure.azcollection

  4. **Reference Secrets in Inventory**

      ```ini
      [all:vars]
      ansible_user="{{ lookup('azure.azcollection.azure_keyvault_secret', 'ansible-user', vault_url='<key-vault-url>') }}"

      ansible_ssh_private_key_file="{{ lookup('azure.azcollection.azure_keyvault_secret', 'ssh-private-key-path', vault_url='<key-vault-url>') }}"

      ansible_ssh_common_args='-o ProxyJump="{{ lookup('azure.azcollection.azure_keyvault_secret', 'jump-host', vault_url='<key-vault-url>') }}" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null'

      [servers]
      server1 ansible_host="{{ lookup('azure.azcollection.azure_keyvault_secret', 'server1-private-ip', vault_url='<key-vault-url>') }}"
      server2 ansible_host="{{ lookup('azure.azcollection.azure_keyvault_secret', 'server2-public-ip', vault_url='<key-vault-url>') }}"
      ```

## How to run the playbook

### Available Tags

  * common: Installs base packages (nano, curl, gpg, ca-certificates…)
  * docker: Installs Docker Engine and required plugins

  
  Run only the `common` tasks:

  `ansible-playbook -i inventory/inventory.ini playbook.yml --tags common`

  Run only the `docker` tasks:

  `ansible-playbook -i inventory/inventory.ini playbook.yml --tags docker`

### Docker Role

The `docker` role installs the following packages (defined in `roles/docker/defaults/main.yml`):

* docker_packages:
  - docker-ce
  - docker-ce-cli
  - containerd.io
  - docker-buildx-plugin
  - docker-compose-plugin

It uses the official [Docker GPG key](https://download.docker.com/linux/ubuntu/gpg)

Handlers are configured to automatically restart the Docker service when necessary.
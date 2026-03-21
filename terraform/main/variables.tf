variable "azure_sub_id" {
  description = "ID of azure subscription"
  type = string
}

variable "private_subnet_name" {
  type = string
}

variable "private_subnet_addr_space" {
  type = list(string)
}

variable "appgateway_subnet_name" {
  type = string
}

variable "appgateway_subnet_addr_space" {
  type = list(string)
}

variable "vnet_addr_space" {
  type = list(string)
}

variable "vnet_name" {
  type = string
}

variable "vm1_name" {
  type = string
}

variable "vm1_nic_name" {
  type = string
}

variable "vm2_name" {
  type = string
}

variable "vm2_nic_name" {
  type = string
}

variable "lb_ip_name" {
  type = string
}

variable "vm1_ip_name" {
  type = string
}

variable "common_tags" {
  description = "Common tag for all resources"
  type        = map(string)
  default = {
    Owner   = "Emart-group"
    Project = "Emart"
    CSP     = "Azure"
  }
}

variable "app_gateway_user_assigned_id_name" {
  type = string
}

variable "tenant_id" {
  type = string
}

variable "jump_host_nsg_name" {
  type = string
}

variable "jump_host_sec_rules" {
  type = map(object({
    name = string
    priority = number
    direction = optional(string, "Inbound")
    access = optional(string, "Deny")
    protocol = optional(string, "*")
    source_port_range = optional(string, "*")
    destination_port_range = optional(string, "*")
    source_address_prefix = optional(string, "*")
    destination_address_prefix = optional(string, "*")
  }))
}
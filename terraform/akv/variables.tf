variable "akv_name" {
  type = string
}

variable "tenant_id" {
  type = string
}

variable "certificate_permissions" {
  type = list(string)
}

variable "key_permissions" {
  type = list(string)
}

variable "secret_permissions" {
  type = list(string)
}

variable "azure_sub_id" {
  description = "ID of azure subscription"
  type = string
}
variable "instance_count" {
  type = number
}

variable "frontend_port" {
  type = number
}

variable "sku_name" {
  type = string
}

variable "sku_tier" {
  type = string
}

variable "app_gateway_name" {
  type = string
}

variable "ssl_certificate_name" {
  type = string
}

variable "azure_sub_id" {
  description = "ID of azure subscription"
  type = string
}
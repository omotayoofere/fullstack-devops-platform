variable "cert_validity" {
  type = number
}

variable "cert_dns_names" {
  type = list(string)
}

variable "akv_cert_name" {
  type = string
}

variable "cert_subject" {
  type = string
}

variable "azure_sub_id" {
  description = "ID of azure subscription"
  type = string
}
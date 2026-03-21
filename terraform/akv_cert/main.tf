provider "azurerm" {
  features {}
  subscription_id = var.azure_sub_id
}

module "azure_keyvault_cert" {
  source = "../modules/akv_cert"
  cert_validity = var.cert_validity
  cert_dns_names = var.cert_dns_names
  akv_cert_name = var.akv_cert_name
  azure_key_vault_id = data.terraform_remote_state.akv.outputs.akv_id
  cert_subject = var.cert_subject
}
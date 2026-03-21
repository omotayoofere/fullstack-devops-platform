provider "azurerm" {
  features {}
  subscription_id = var.azure_sub_id
}

module "azure_key_vault" {
  source = "../modules/akv"
  rg_region = data.terraform_remote_state.rg.outputs.rg_region
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  akv_name = var.akv_name
}

module "azure_key_vault_access_policy" {
  source = "../modules/akv_access_policy"
  azure_key_vault_id = module.azure_key_vault.akv_id
  azure_tenant_id = var.tenant_id
  certificate_permissions = var.certificate_permissions
  key_permissions = var.key_permissions
  secret_permissions = var.secret_permissions
  azure_user_object_id = data.terraform_remote_state.main.outputs.app_gateway_user_assigned_principal_id
}

# module "azure_current_user_key_vault_access_policy" {
#   source = "../modules/akv_access_policy"
#   azure_key_vault_id = module.azure_key_vault.akv_id
#   azure_tenant_id = var.tenant_id
#   certificate_permissions = var.certificate_permissions
#   key_permissions = var.key_permissions
#   secret_permissions = var.secret_permissions
#   azure_user_object_id = data.azurerm_client_config.current.object_id
# }

module "current_user_policy" {
  depends_on = [ module.azure_key_vault_access_policy ]
  source = "../modules/akv_access_policy"
  azure_key_vault_id = module.azure_key_vault.akv_id
  azure_tenant_id = var.tenant_id
  key_permissions = ["Get", "List", "Backup", "Delete", "Purge", "Recover", "Restore", "Create"]
  azure_user_object_id = "b636ab7a-6a60-40d0-8d01-c90708c4bd1f"
  secret_permissions = ["Get", "List", "Backup", "Delete", "Purge", "Recover", "Restore", "Set"]
  certificate_permissions = var.certificate_permissions
}
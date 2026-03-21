provider "azurerm" {
  features {}
  subscription_id = var.azure_sub_id
}

module "appgateway" {
  source = "../modules/appGateway"
  instance_count = var.instance_count
  frontend_port = var.frontend_port
  sku_name = var.sku_name
  sku_tier = var.sku_tier
  gateway_subnet_id = data.terraform_remote_state.main.outputs.appgateway_subnet_id
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  app_gateway_name = var.app_gateway_name
  rg_region = data.terraform_remote_state.rg.outputs.rg_region
  frontend_ip_addr = data.terraform_remote_state.main.outputs.lb_public_ip_id
  backends = {
    server1_nic = data.terraform_remote_state.main.outputs.vm1_nic_id
    server2_nic = data.terraform_remote_state.main.outputs.vm2_nic_id
  }
  appgw_cert_secret_id = data.terraform_remote_state.akv_cert.outputs.appgw_cert_secret_id
  ssl_certificate_name = var.ssl_certificate_name
  app_gateway_user_assigned_id = [data.terraform_remote_state.main.outputs.app_gateway_user_assigned_id]
}

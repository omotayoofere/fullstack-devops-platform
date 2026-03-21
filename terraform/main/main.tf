provider "azurerm" {
  features {}
  subscription_id = var.azure_sub_id
}

module "vnet" {
  source = "../modules/vnet"
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  rg_region = data.terraform_remote_state.rg.outputs.rg_region
  vnet_addr_space = var.vnet_addr_space
  vnet_name = var.vnet_name
}

module "private_subnet" {
  source = "../modules/subnet"
  subnet_addr_space = var.private_subnet_addr_space
  subnet_name = var.private_subnet_name
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  vnet_name = module.vnet.vnet_name
}

module "jump-host-sec-group" { #Allows traffic from jump host's CIDR
  source = "../modules/secGroup"
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  rg_region = data.terraform_remote_state.rg.outputs.rg_region
  public_subnet_id = module.private_subnet.subnet_id
  sec_rules = var.jump_host_sec_rules
  nsg_name = var.jump_host_nsg_name
  tags = merge(
    local.common_tags
  )
}

module "appgateway_subnet" {
  source = "../modules/subnet"
  subnet_addr_space = var.appgateway_subnet_addr_space
  subnet_name = var.appgateway_subnet_name
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  vnet_name = module.vnet.vnet_name
}

module "vm1_public_ip" {
  source = "../modules/publicIp"
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  rg_region = data.terraform_remote_state.rg.outputs.rg_region
  ip_name = var.vm1_ip_name
  tags = merge(
    local.common_tags
  )
}

module "vm1" {
  source = "../modules/vm"
  subnet_id = module.private_subnet.subnet_id
  vm_name = var.vm1_name
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  rg_region = data.terraform_remote_state.rg.outputs.rg_region
  public_ip = module.vm1_public_ip.ip_address_id
  vm_nic = var.vm1_nic_name
  tags = merge(
    local.common_tags
  )
}

module "vm2" {
  source = "../modules/vm"
  subnet_id = module.private_subnet.subnet_id
  vm_name = var.vm2_name
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  rg_region = data.terraform_remote_state.rg.outputs.rg_region
  vm_nic = var.vm2_nic_name
  tags = merge(
    local.common_tags
  )
}

module "lb_public_ip" {
  source = "../modules/publicIp"
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  rg_region = data.terraform_remote_state.rg.outputs.rg_region
  ip_name = var.lb_ip_name
  tags = merge(
    local.common_tags
  )
}

module "app_gateway_user_assigned_id" {
  source = "../modules/user_assigned_identities"
  rg_region = data.terraform_remote_state.rg.outputs.rg_region
  rg_name = data.terraform_remote_state.rg.outputs.rg_name
  user_assigned_identity_name = var.app_gateway_user_assigned_id_name
  common_tags = merge(
    local.common_tags
  )
}

# module "lb" {
#   source = "../modules/lb"
#   rg_name = data.terraform_remote_state.rg.outputs.rg_name
#   rg_location = data.terraform_remote_state.rg.outputs.rg_region
#   vnet_id = module.vnet.vnet_id
#   backends = {
#     vm1 = module.vm1.vm_private_ip
#     vm2 = module.vm2.vm_private_ip
#   }
#   lb_backend_port = var.lb_backend_port
#   lb_frontend_port = var.lb_frontend_port
#   lb_name = var.lb_name
#   health_probe_name = var.health_probe_name
#   public_ip_id = module.lb_public_ip.ip_address_id
#   address_pool_name = var.address_pool_name
#   health_probe_port = var.health_probe_port
# }




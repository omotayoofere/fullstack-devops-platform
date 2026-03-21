data "terraform_remote_state" "rg" {
  backend = "local"

  config = {
    path = "../rg/terraform.tfstate"
  }
}

data "terraform_remote_state" "akv" {
  backend = "local"

  config = {
    path = "../akv/terraform.tfstate"
  }
}

data "terraform_remote_state" "akv_cert" {
  backend = "local"

  config = {
    path = "../akv_cert/terraform.tfstate"
  }
}

data "terraform_remote_state" "main" {
  backend = "local"

  config = {
    path = "../main/terraform.tfstate"
  }
}


data "azurerm_client_config" "current" {}

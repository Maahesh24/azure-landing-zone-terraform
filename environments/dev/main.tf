# Dev environment root - isolated state per environment
terraform {
  backend "azurerm" {
    # Configure in CI / locally; no secrets in git.
    # resource_group_name  = "rg-tfstate"
    # storage_account_name = "<your-storage-account>"
    # container_name       = "tfstate"
    # key                  = "landing-zone/dev.tfstate"
  }
}
provider "azurerm" {
  features {}
}
module "landing_zone" {
  source             = "../../modules/landing-zone"
  environment        = "dev"
  location           = "centralindia"
  vnet_address_space = "10.0.0.0/16"
  app_subnet_prefix  = "10.0.1.0/24"
  data_subnet_prefix = "10.0.2.0/24"
}

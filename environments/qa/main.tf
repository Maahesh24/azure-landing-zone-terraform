# QA environment root - backend key: landing-zone/qa.tfstate (configure outside git)
provider "azurerm" {
  features {}
}
module "landing_zone" {
  source             = "../../modules/landing-zone"
  environment        = "qa"
  location           = "centralindia"
  vnet_address_space = "10.1.0.0/16"
  app_subnet_prefix  = "10.1.1.0/24"
  data_subnet_prefix = "10.1.2.0/24"
}

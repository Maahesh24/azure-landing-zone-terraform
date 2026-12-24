# Prod environment root - backend key: landing-zone/prod.tfstate (configure outside git)
# Require manual approval before apply in your pipeline.
provider "azurerm" {
  features {}
}
module "landing_zone" {
  source             = "../../modules/landing-zone"
  environment        = "prod"
  location           = "centralindia"
  vnet_address_space = "10.2.0.0/16"
  app_subnet_prefix  = "10.2.1.0/24"
  data_subnet_prefix = "10.2.2.0/24"
}

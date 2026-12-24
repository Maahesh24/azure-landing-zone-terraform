variable "workload" {
  type    = string
  default = "landingzone"
}
variable "environment" {
  type = string
  validation {
    condition     = contains(["dev", "qa", "prod"], var.environment)
    error_message = "environment must be dev, qa or prod."
  }
}
variable "location" {
  type    = string
  default = "centralindia"
}
variable "vnet_address_space" {
  type    = string
  default = "10.0.0.0/16"
}
variable "app_subnet_prefix" {
  type    = string
  default = "10.0.1.0/24"
}
variable "data_subnet_prefix" {
  type    = string
  default = "10.0.2.0/24"
}
variable "tags" {
  type    = map(string)
  default = { owner = "Mahesh Potdar" }
}

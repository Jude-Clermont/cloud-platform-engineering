terraform {
  required_version = ">= 1.6, < 2.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}
provider "azurerm" {
  features {}
}
variable "prefix" {
  type    = string
  default = "demo"
  validation {
    condition     = can(regex("^[a-z][a-z0-9]{2,9}$", var.prefix))
    error_message = "Use 3 to 10 lowercase letters or digits starting with a letter."
  }
}
variable "location" {
  type    = string
  default = "uksouth"
}
module "lab" {
  source   = "../../modules/aks"
  name     = "${var.prefix}-aks"
  location = var.location
}
output "group" {
  value = module.lab.group
}
output "name" {
  value = module.lab.name
}

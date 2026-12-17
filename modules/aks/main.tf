terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.0, < 5.0"
    }
  }
}
variable "name" {
  type = string
}
variable "location" {
  type = string
}
resource "azurerm_resource_group" "lab" {
  name     = "rg-${var.name}"
  location = var.location
}
output "group" {
  value = azurerm_resource_group.lab.name
}
resource "azurerm_kubernetes_cluster" "lab" {
  name                      = var.name
  location                  = azurerm_resource_group.lab.location
  resource_group_name       = azurerm_resource_group.lab.name
  dns_prefix                = var.name
  oidc_issuer_enabled       = true
  workload_identity_enabled = true
  default_node_pool {
    name       = "system"
    node_count = 1
    vm_size    = "Standard_D2s_v5"
  }
  identity {
    type = "SystemAssigned"
  }
  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    load_balancer_sku   = "standard"
  }
}
output "name" {
  value = azurerm_kubernetes_cluster.lab.name
}

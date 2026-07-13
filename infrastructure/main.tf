terraform {
  required_version = ">= 1.1.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = "${var.label_prefix}-h09-rg"
  location = var.location
}

resource "azurerm_kubernetes_cluster" "app" {
  name                = "${var.label_prefix}-h09-aks"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "${var.label_prefix}-h09"

  default_node_pool {
    name                = "default"
    vm_size             = "Standard_B2as_v2"
    node_count          = 1
    enable_auto_scaling = true
    min_count           = 1
    max_count           = 3
  }

  identity {
    type = "SystemAssigned"
  }
}
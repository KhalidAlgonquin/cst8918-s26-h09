terraform {
  required_version = ">= 1.5.0"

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

resource "azurerm_resource_group" "app" {
  name     = "${var.label_prefix}-h09-rg"
  location = var.location
}

resource "azurerm_kubernetes_cluster" "app" {
  name                = "${var.label_prefix}-h09-aks"
  location            = azurerm_resource_group.app.location
  resource_group_name = azurerm_resource_group.app.name
  dns_prefix          = "${var.label_prefix}-h09"

  default_node_pool {
    name                 = "default"
    vm_size              = var.vm_size
    auto_scaling_enabled = true
    min_count            = 1
    max_count            = 3
    os_disk_size_gb      = 30
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    Environment = "Lab"
    Course      = "CST8918"
    Lab         = "H09"
  }
}

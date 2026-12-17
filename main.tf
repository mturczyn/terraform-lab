terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "~> 3.0.2"
    }
  }

  required_version = ">= 1.1.0"

  cloud {
    organization = "intrinsic-michal-turczyn"
    workspaces {
      name = "terraform-lab"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "terraform_lab_rg" {
  name     = var.resource_group_name
  location = "polandcentral"

  tags = {
    Environment = "Terraform Lab"
    IaC   = "Terraform"
  }
}

resource "azurerm_virtual_network" "vnet" {
  name = "myTFvnet"
  address_space = ["10.0.0.0/16"]
  location = "polandcentral"
  resource_group_name = azurerm_resource_group.terraform_lab_rg.name
}
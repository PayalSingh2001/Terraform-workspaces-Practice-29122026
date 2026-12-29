terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "azurerm" {
  features {}
}

locals {
  environment = terraform.workspace

  resource_group_names = {
    dev  = "rg-tf-workspace-dev"
    test = "rg-tf-workspace-test"
    prod = "rg-tf-workspace-prod"
  }
}

resource "azurerm_resource_group" "rg" {
  name     = local.resource_group_names[local.environment]
  location = var.location

  tags = {
    Environment = local.environment
    ManagedBy   = "Terraform"
  }
}
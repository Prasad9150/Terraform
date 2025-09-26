terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.5.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.30.0"
    }
  }
}
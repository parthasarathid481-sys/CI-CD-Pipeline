terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.116"
    }
  }

  # ✅ Remote backend for state storage
  backend "azurerm" {
    resource_group_name   = "rg-terraform-state"     # RG where your storage account lives
    storage_account_name  = "yourstorageacctname"    # must be globally unique
    container_name        = "tfstate"                # blob container for state
    key                   = "sampleapi.tfstate"      # the file name of state blob
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group
  location = var.location
}

resource "azurerm_service_plan" "plan" {
  name                = var.app_service_plan
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Windows"
  sku_name            = "B1"
}

resource "azurerm_windows_web_app" "app" {
  name                = var.webapp_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  service_plan_id     = azurerm_service_plan.plan.id

  site_config {
    application_stack {
      current_stack  = "dotnet"
      dotnet_version = "v8.0"
    }
  }

  app_settings = {
    WEBSITE_RUN_FROM_PACKAGE              = "1"
    NEW_RELIC_LICENSE_KEY                 = var.newrelic_license
    NEW_RELIC_APP_NAME                    = var.newrelic_app_name
    NEW_RELIC_DISTRIBUTED_TRACING_ENABLED = "true"
    NEW_RELIC_LOG                         = "stdout"
  }
}



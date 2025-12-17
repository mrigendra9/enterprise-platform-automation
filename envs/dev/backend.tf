terraform {
  backend "azurerm" {
    # TODO: replace with your actual backend values
    resource_group_name  = "rg-tfstate-dev"
    storage_account_name = "sttfstatedev001"
    container_name       = "tfstate"
    key                  = "enterprise-platform-automation/dev/layer0.tfstate"
  }
}
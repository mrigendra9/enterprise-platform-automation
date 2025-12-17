provider "azurerm" {
  features {}

  # NOTE:
  # Tenant-level and management group operations require:
  # - Azure AD Global Admin / Privileged Role Admin / MG Contributor
  # - Proper permissions at Tenant Root Group.
}
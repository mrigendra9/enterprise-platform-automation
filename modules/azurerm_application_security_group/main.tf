resource "azurerm_application_security_group" "this" {
  for_each = var.asgs

  name                = each.value.name
  location            = var.location
  resource_group_name = var.rg_name

  tags = local.tags
}
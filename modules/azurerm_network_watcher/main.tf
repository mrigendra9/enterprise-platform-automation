resource "azurerm_network_watcher" "this" {
  name                = "nw-${var.location}"
  location            = var.location
  resource_group_name = var.rg_name

  tags = local.tags
}
resource "azurerm_linux_virtual_machine" "linux" {
  for_each = {
    for k, v in var.vms : k => v
    if lower(v.os_type) == "linux"
  }

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  size                = each.value.size

  admin_username = each.value.admin_username

  # NOTE: For production, please use SSH key instead of password.
  # Placeholder:
  disable_password_authentication = true

  network_interface_ids = [
    for nic_key in each.value.nic_keys : var.nics[nic_key]
  ]

  source_image_reference {
    publisher = each.value.source_image_reference.publisher
    offer     = each.value.source_image_reference.offer
    sku       = each.value.source_image_reference.sku
    version   = each.value.source_image_reference.version
  }

  os_disk {
    caching              = each.value.os_disk.caching
    storage_account_type = each.value.os_disk.storage_account_type
    disk_size_gb         = each.value.os_disk.disk_size_gb
  }

  dynamic "identity" {
    for_each = each.value.identity.type != "" ? [each.value.identity] : []
    content {
      type         = identity.value.type
      identity_ids = identity.value.uami_ids
    }
  }

  tags = local.tags
}

resource "azurerm_windows_virtual_machine" "windows" {
  for_each = {
    for k, v in var.vms : k => v
    if lower(v.os_type) == "windows"
  }

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  size                = each.value.size

  admin_username = each.value.admin_username
  # Password production me KV se lena, yahan intentionally skip kiya hai

  network_interface_ids = [
    for nic_key in each.value.nic_keys : var.nics[nic_key]
  ]

  source_image_reference {
    publisher = each.value.source_image_reference.publisher
    offer     = each.value.source_image_reference.offer
    sku       = each.value.source_image_reference.sku
    version   = each.value.source_image_reference.version
  }

  os_disk {
    caching              = each.value.os_disk.caching
    storage_account_type = each.value.os_disk.storage_account_type
    disk_size_gb         = each.value.os_disk.disk_size_gb
  }

  dynamic "identity" {
    for_each = each.value.identity.type != "" ? [each.value.identity] : []
    content {
      type         = identity.value.type
      identity_ids = identity.value.uami_ids
    }
  }

  tags = local.tags
}


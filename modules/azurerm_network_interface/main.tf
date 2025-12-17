resource "azurerm_network_interface" "this" {
  for_each = var.vm_nics

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = var.subnets[each.value.subnet_key]
    private_ip_address_allocation = each.value.private_ip_allocation
  }

  tags = local.tags
}

# NSG association at NIC level (if nsg_key provided)
resource "azurerm_network_interface_security_group_association" "nic_nsg" {
  for_each = {
    for k, nic in var.vm_nics :
    k => nic
    if try(nic.nsg_key, null) != null
  }

  network_interface_id      = azurerm_network_interface.this[each.key].id
  network_security_group_id = var.nsgs[each.value.nsg_key]
}

# ASG association at NIC level (if asg_keys provided)
resource "azurerm_network_interface_application_security_group_association" "nic_asg" {
  for_each = {
    for k, nic in var.vm_nics :
    k => nic
    if length(try(nic.asg_keys, [])) > 0
  }

  # 1 NIC : multiple ASG mapping ke liye thoda alag model chahiye hota hai,
  # yahan simplified pattern hai: pehle ASG list ka first element use kar rahe
  # tum isko later flatten kar ke multiple associations bana sakte ho.
  network_interface_id          = azurerm_network_interface.this[each.key].id
  application_security_group_id = var.asgs[each.value.asg_keys[0]]
}
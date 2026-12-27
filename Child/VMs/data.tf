data "azurerm_network_interface" "vm_nic" {
  for_each = var.VM
  name                = each.value.network_interface
  resource_group_name = each.value.resource_group_name
  
}
data "azurerm_network_interface" "nics" {
    for_each = var.vm_detail
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}

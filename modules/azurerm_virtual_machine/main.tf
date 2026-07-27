
resource "azurerm_linux_virtual_machine" "vm" {
    for_each = var.vm_detail
    name=each.value.vm_name
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  size = each.value.vm_size
  admin_username = each.value.admin_username
  admin_password = each.value.admin_password
  network_interface_ids = [data.azurerm_network_interface.nics[each.key].id]
  disable_password_authentication=false

    os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "16.04-LTS"
    version   = "latest"
  }
}

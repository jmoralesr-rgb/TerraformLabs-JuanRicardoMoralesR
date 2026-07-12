resource "azurerm_linux_virtual_machine" "demo_import" {
  name                = "demo-vm-import"
  resource_group_name = "miResourceGroupImport"
  location            = "centralus"
  size                = "Standard_D2s_v3"
  admin_username      = "azureuser"
  computer_name       = "demo-vm-import"

  disable_password_authentication = true
  encryption_at_host_enabled      = false
  secure_boot_enabled             = false
  vtpm_enabled                    = false
  tags                            = {}

  network_interface_ids = [
    "/subscriptions/a66cfc95-c2f6-4628-bc86-c7cb6ba68a51/resourceGroups/miResourceGroupImport/providers/Microsoft.Network/networkInterfaces/demo-vm-importVMNic"
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCSuCG9DbAOFZkqzAmWNDRbRj7iyKgKuGpi77KfIOHiO0hn/Ky9+6jzi5yyau0ugzK80REscLaGcmWRIASCruX9cN6uErkEY2wsAFoojswSpqJcgf5m+/LGNFfzWJ2r18xQAPPKD0u6/ap3xgWdgRpIcr2x7EN1TReECpvb5GYxDCxjKwv8y6ovOW5MCBlqw3gJq5uu0ssrpMO1Y4qEmPjrHL0EnhJ9YfMMFjFdwqmPf/Yy3jSNYIVBbg+6VVxBbps8Ad+BL3rXGFsBd7uTh82fmgo7naO+ouFSfv5EalprdAzuTDq3cHrsH1L+GSk5Zd+G9szmxs7bVoIbt21erZnN"
  }

  os_disk {
    name                 = "demo-vm-import_disk1_94b15f0284d8473db90dca64100a7f59"
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
    disk_size_gb         = 30
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}
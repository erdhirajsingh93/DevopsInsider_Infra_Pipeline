subscription_id = "d7097beb-42ed-4653-8e38-50c399bbc8d3"


resource_groups = {
  "rg-1" = {
    name     = "dhiraj-resource-group1"
    location = "central india"
  }
  "rg-2" = {
    name     = "dhiraj-resource-group2"
    location = "central india"
    managed_by = "dhiraj"
    tags     = {
      environment = "dev"
      owner       = "dhiraj"
} }}

storage_accounts = {
  "stg-1" = {
    name                     = "dhirajstorageaccount9871"
    account_tier             = "Standard"
    resource_group_name      = "dhiraj-resource-group1"
    location                 = "central india"
    account_replication_type = "LRS"

  }
}


virtual_networks = {
  vnet1 = {
    name                = "main-vnet"
    address_space       = ["10.0.0.0/16"]
    location            = "central india"
    resource_group_name = "dhiraj-resource-group1"
    subnets = {
      subnet1 = {
        name             = "frontend-subnet"
        address_prefixes = ["10.0.1.0/24"]
      }
      subnet2 = {
        name             = "backend-subnet"
        address_prefixes = ["10.0.2.0/24"]
      }
      subnet3 = {
        name             = "AzureBastionSubnet"
        address_prefixes = ["10.0.3.0/24"]
      }
    }
  }
  }

public_ips = {
  ip1 = {
    name                = "dhiraj-public-ip1"
    resource_group_name = "dhiraj-resource-group1"
    location            = "central india"
    allocation_method   = "Static"
  }
}


network_interfaces = {
  nic1 = {
    name                 = "dhiraj-nic1"
    location             = "central india"
    resource_group_name  = "dhiraj-resource-group1"
    subnet_name          = "frontend-subnet"
    virtual_network_name = "secondary-vnet"
    ip_configurations = [{
      name                          = "dhiraj-nic1-ip"
      private_ip_address_allocation = "Dynamic"
    }]
  }
}



linux_virtual_machines = {
  vm1 = {
    name                            = "dhiraj-vm1"
    resource_group_name             = "dhiraj-resource-group1"
    location                        = "central india"
    size                            = "standard_b1s"
    admin_username                  = "dhirajk234"
    admin_password                  = "Hanuman@12345"
    disable_password_authentication = false
    network_interface_name          = "dhiraj-nic1"

    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-focal"
      sku       = "20_04-lts"
      version   = "latest"
    }
  }
}
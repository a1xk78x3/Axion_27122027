rg = {
  RG1 = {
    name     = "My-RG"
    location = "Central India"
  }
}

vnet = {
  Vnet1 = {
    name                = "My-Vnet"
    location            = "Central India"
    address_space       = ["10.0.0.0/16"]
    resource_group_name = "My-RG"
  }
}
subnet = {
  Subnet1 = {
    name                 = "My-Subnet"
    resource_group_name  = "My-RG"
    virtual_network_name = "My-Vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

nic = {
  NIC1 = {
    name                = "My-NIC"
    location            = "Central India"
    resource_group_name = "My-RG"
    subnet_name         = "My-Subnet"
    vnet_name           = "My-Vnet"
    ip_configuration = {
      name                          = "My-IP-Config"
      private_ip_address_allocation = "Dynamic"
    }
  }
}
vm = {
  VM1 = {
    name                = "My-VM"
    location            = "Central India"
    resource_group_name = "My-RG"
    network_interface   = "My-NIC"
    vm_size             = "Standard_B1s"
  }
}
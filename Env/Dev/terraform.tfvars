
resource_groups = {

  rg1 = {
    name     = "rg1"
    location = "East US"
  }
}

vnets = {
  vnet1 = {
    name                = "vnet1"
    location            = "East US"
    resource_group_name = "rg1"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "subnet1"
    resource_group_name  = "rg1"
    virtual_network_name = "vnet1"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

vms = {
  vm1 = {
    name                = "vm1"
    nic_name            = "nic1"
    resource_group_name = "rg1"
    location            = "East US"
    size                = "Standard_B1s"
    admin_username      = "azureuser"
    admin_password      = "CHANGE_ME_StrongP@ss123!"
    subnet_key          = "subnet1"
  }
}
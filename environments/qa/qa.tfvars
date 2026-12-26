resource_groups = {
  "nextops-qa" = {
    name       = "rg-nextops-qa-eus-001"
    location   = "East US"
    managed_by = null
  }
}

virtual_networks = {
  "nextops-qa" = {
    name                = "vnet-nextops-qa-eus-001"
    location            = "East US"
    resource_group_name = "rg-nextops-qa-eus-001"
    address_space       = ["10.20.0.0/16"]
  }
}

subnets = {
  "nextops-qa" = {
    name                 = "snet-nextops-qa-app-001"
    resource_group_name  = "rg-nextops-qa-eus-001"
    virtual_network_name = "vnet-nextops-qa-eus-001"
    address_prefixes     = ["10.20.1.0/24"]
  }
}

linux_virtual_machines = {
  "nextops-qa" = {
    name                       = "vm-nextops-qa-eus-001"
    location                   = "East US"
    resource_group_name        = "rg-nextops-qa-eus-001"
    size                       = "Standard_D2as_v4"
    admin_username             = "nextopsqa"
    admin_password             = "Pardeeptanwar@9"
    subnet_name                = "snet-nextops-qa-app-001"
    virtual_network_name       = "vnet-nextops-qa-eus-001"
    subnet_resource_group_name = "rg-nextops-qa-eus-001"
    ssh_source_address_prefix  = "*"
    image_publisher            = "Canonical"
    image_offer                = "0001-com-ubuntu-server-jammy"
    image_sku                  = "22_04-lts-gen2"
    image_version              = "latest"
    custom_data_file           = "install_nginx.sh"
  }
}

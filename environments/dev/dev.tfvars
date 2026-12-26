resource_groups = {
  "nextops-dev" = {
    name       = "rg-nextops-dev-eus-001"
    location   = "East US"
    managed_by = null
  }
}

virtual_networks = {
  "nextops-dev" = {
    name                = "vnet-nextops-dev-eus-001"
    location            = "East US"
    resource_group_name = "rg-nextops-dev-eus-001"
    address_space       = ["10.10.0.0/16"]
  }
}

subnets = {
  "nextops-dev" = {
    name                 = "snet-nextops-dev-app-001"
    resource_group_name  = "rg-nextops-dev-eus-001"
    virtual_network_name = "vnet-nextops-dev-eus-001"
    address_prefixes     = ["10.10.1.0/24"]
  }
}

linux_virtual_machines = {
  "nextops-dev" = {
    name                       = "vm-nextops-dev-eus-001"
    location                   = "East US"
    resource_group_name        = "rg-nextops-dev-eus-001"
    size                       = "Standard_D2as_v4"
    admin_username             = "nextopsdev"
    admin_password             = "Pardeeptanwar@9"
    subnet_name                = "snet-nextops-dev-app-001"
    virtual_network_name       = "vnet-nextops-dev-eus-001"
    subnet_resource_group_name = "rg-nextops-dev-eus-001"
    ssh_source_address_prefix  = "*"
    image_publisher            = "Canonical"
    image_offer                = "0001-com-ubuntu-server-jammy"
    image_sku                  = "22_04-lts-gen2"
    image_version              = "latest"
    custom_data_file           = "install_nginx.sh"
  }
}

resource_groups = {
  "nextops-prod" = {
    name       = "rg-nextops-prod-cin-001"
    location   = "Central India"
    managed_by = null
  }
}

virtual_networks = {
  "nextops-prod" = {
    name                = "vnet-nextops-prod-cin-001"
    location            = "Central India"
    resource_group_name = "rg-nextops-prod-cin-001"
    address_space       = ["10.30.0.0/16"]
  }
}

subnets = {
  "nextops-prod" = {
    name                 = "snet-nextops-prod-app-001"
    resource_group_name  = "rg-nextops-prod-cin-001"
    virtual_network_name = "vnet-nextops-prod-cin-001"
    address_prefixes     = ["10.30.1.0/24"]
  }
}

linux_virtual_machines = {
  "nextops-prod" = {
    name                       = "vm-nextops-prod-cin-001"
    location                   = "Central India"
    resource_group_name        = "rg-nextops-prod-cin-001"
    size                       = "Standard_D2s_v5"
    admin_username             = "nextopsprod"
    admin_password             = "Pardeeptanwar@9"
    subnet_name                = "snet-nextops-prod-app-001"
    virtual_network_name       = "vnet-nextops-prod-cin-001"
    subnet_resource_group_name = "rg-nextops-prod-cin-001"
    ssh_source_address_prefix  = "*"
    image_publisher            = "Canonical"
    image_offer                = "0001-com-ubuntu-server-jammy"
    image_sku                  = "22_04-lts-gen2"
    image_version              = "latest"
    custom_data_file           = "install_nginx.sh"
  }
}

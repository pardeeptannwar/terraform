variable "resource_groups" {
  type = map(object({
    name       = string
    location   = string
    managed_by = string
  }))
  default = {
    "nextops-prod" = {
      name       = "rg-nextops-prod-cin-001"
      location   = "Central India"
      managed_by = null
    }
  }
}

variable "virtual_networks" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
  default = {
    "nextops-prod" = {
      name                = "vnet-nextops-prod-cin-001"
      location            = "Central India"
      resource_group_name = "rg-nextops-prod-cin-001"
      address_space       = ["10.30.0.0/16"]
    }
  }
}

variable "subnets" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
  default = {
    "nextops-prod" = {
      name                 = "snet-nextops-prod-app-001"
      resource_group_name  = "rg-nextops-prod-cin-001"
      virtual_network_name = "vnet-nextops-prod-cin-001"
      address_prefixes     = ["10.30.1.0/24"]
    }
  }
}

variable "linux_virtual_machines" {
  type = map(object({
    name                       = string
    location                   = string
    resource_group_name        = string
    size                       = string
    admin_username             = string
    admin_password             = string
    subnet_name                = string
    virtual_network_name       = string
    subnet_resource_group_name = string
    ssh_source_address_prefix  = string
    image_publisher            = string
    image_offer                = string
    image_sku                  = string
    image_version              = string
    custom_data_file           = string
  }))
  default = {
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
}

variable "subscription_id" {
    type = string
}

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
    managed_by = optional(string)
    tags     = optional(map(string))
  }))
  default = {}
}

variable "linux_virtual_machines" {
  type = map(object({
    name                  = string
    resource_group_name   = string
    location              = string
    size                  = string
    admin_username        = string
    admin_password      = string 
  disable_password_authentication = bool
  network_interface_name = string
    # network_interface_ids = list(string)
    
    os_disk = object({
      caching              = string
      storage_account_type = string
    })
    
    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })}))
}


variable "network_interfaces" {
  type        = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_name        = string
    virtual_network_name = string
    ip_configurations   = list(object({
      name                          = string
      subnet_id                     = optional(string)
      private_ip_address_allocation = string
    }))
  }))

  default     = {}
}

variable "public_ips" {
    type = map(object({
        name                = string
        resource_group_name = string
        location            = string
        allocation_method   = string
    }))
  
}

variable "storage_accounts" {
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
  }))
  default = {}
  }


  variable "virtual_networks" {
  type = map(object({
    name                = string
    address_space       = optional(list(string))
    location            = string
    resource_group_name = string
    bgp_community      = optional(string)
    dns_servers        = optional(list(string))
    edge_zone         = optional(string)
    flow_timeout_in_minutes = optional(number)
    ip_address_pool = optional(object({
      name                = string
      address_prefixes    = list(string)
    }))
    ddos_protection_plan = optional(object({
      id = string
    }))
    encryption = optional(object({
      key_vault_key_id = string
      key_vault_id     = string
    }))
    subnets             = optional(map(object({
      name            = string
      address_prefixes = optional(list(string))
    })))
  }))
}
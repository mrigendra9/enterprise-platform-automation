variable "vms" {
  description = <<EOT
Virtual Machines configuration.

Key = logical VM key.

Each object:
- name
- rg_name
- location
- size
- nic_keys: list of logical NIC keys (used to map to NIC IDs)
- admin_username
- os_type: "linux" or "windows"
- source_image_reference: publisher, offer, sku, version
- os_disk: caching, storage_account_type, disk_size_gb
- identity: type + uami_ids
EOT

  type = map(object({
    name     = string
    rg_name  = string
    location = string
    size     = string

    nic_keys = list(string)

    admin_username = string
    os_type        = string

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })

    os_disk = object({
      caching              = string
      storage_account_type = string
      disk_size_gb         = number
    })

    identity = object({
      type     = string       # "SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"
      uami_ids = list(string) # UAMI IDs
    })
  }))
}

variable "nics" {
  description = "Map of logical NIC keys to NIC IDs (from vm_nics module)."
  type        = map(string)
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for VMs."
  type        = map(string)
  default     = {}
}


variable "vms" {
  type = map(object({
    name     = string
    rg_name  = string
    location = string
    size     = string

    nic_keys = list(string)

    admin_username = string
    os_type        = string

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })

    os_disk = object({
      caching              = string
      storage_account_type = string
      disk_size_gb         = number
    })

    identity = object({
      type     = string
      uami_ids = list(string)
    })
  }))
}

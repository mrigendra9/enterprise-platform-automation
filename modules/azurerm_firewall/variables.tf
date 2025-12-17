variable "name" {
  description = "Azure Firewall name."
  type        = string
}

variable "rg_name" {
  description = "Resource group name for Firewall."
  type        = string
}

variable "location" {
  description = "Location for Firewall."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for Azure Firewall (AzureFirewallSubnet)."
  type        = string
}

variable "public_ip_id" {
  description = "Public IP ID associated with Firewall."
  type        = string
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for Firewall."
  type        = map(string)
  default     = {}
}
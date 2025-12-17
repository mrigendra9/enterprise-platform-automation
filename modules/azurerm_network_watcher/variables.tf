variable "rg_name" {
  description = "Resource group name for Network Watcher."
  type        = string
}

variable "location" {
  description = "Location where Network Watcher will be created."
  type        = string
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for Network Watcher."
  type        = map(string)
  default     = {}
}
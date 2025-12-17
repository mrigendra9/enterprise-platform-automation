variable "rg_name" {
  description = "Resource group name for ASGs."
  type        = string
}

variable "location" {
  description = "Location for ASGs."
  type        = string
}

variable "asgs" {
  description = "Map of ASG configs."
  type = map(object({
    name = string
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for ASGs."
  type        = map(string)
  default     = {}
}
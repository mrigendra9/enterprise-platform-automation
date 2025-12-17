variable "subnets" {
  description = "Map of logical subnet keys to subnet IDs."
  type        = map(string)
}

variable "route_tables" {
  description = "Map of logical route table keys to route table IDs."
  type        = map(string)
}

variable "associations_config" {
  description = <<EOT
Associations between subnets and route tables.

Key = logical association name.

Each object:
- subnet_key: key from subnets map
- route_table_key: key from route_tables map
EOT

  type = map(object({
    subnet_key      = string
    route_table_key = string
  }))
}
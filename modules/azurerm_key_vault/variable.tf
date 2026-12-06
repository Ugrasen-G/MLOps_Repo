variable "key_vault_names" {
  description = "Map of key vault names and their properties"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    sku_name            = string
  }))
}
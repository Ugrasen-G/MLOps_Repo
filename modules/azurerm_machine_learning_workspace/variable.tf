variable "workspace_name" {
  description = "Map of workspace names and their properties"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    storage_account_name = string
    key_vault_name       = string 
    application_insights_name = string
  })) 
}
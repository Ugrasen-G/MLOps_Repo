variable "workspace_name" {
  description = "Map of workspace names and their properties"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  })) 
}
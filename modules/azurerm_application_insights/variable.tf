variable "application_insights_names" {
  description = "Map of application insights names and their properties"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}
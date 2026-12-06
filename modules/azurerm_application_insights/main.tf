# Application Insights
resource "azurerm_application_insights" "ml_ai" {
    for_each = var.application_insights_names
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  application_type    = "web"
}
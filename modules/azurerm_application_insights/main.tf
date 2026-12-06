# Application Insights
resource "azurerm_application_insights" "ml_ai" {
  name                = "kp-ml-appinsights"
  location            = azurerm_resource_group.ml_rg.location
  resource_group_name = azurerm_resource_group.ml_rg.name
  application_type    = "web"
}
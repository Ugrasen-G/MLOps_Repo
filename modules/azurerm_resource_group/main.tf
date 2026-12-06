resource "azurerm_resource_group" "ml_rg" {
    for_each = var.rg-names
  name     = each.value.name
  location = each.value.location
}







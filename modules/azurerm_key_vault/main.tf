data "azurerm_client_config" "current" {}

# Key Vault
resource "azurerm_key_vault" "ml_kv" {
  name                = "kpmlkeyvault12345"
  location            = azurerm_resource_group.ml_rg.location
  resource_group_name = azurerm_resource_group.ml_rg.name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  purge_protection_enabled = true
}

data "azurerm_client_config" "current" {}

# Key Vault
resource "azurerm_key_vault" "ml_kv" {
    for_each = var.key_vault_names
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = each.value.sku_name

  purge_protection_enabled = true
}

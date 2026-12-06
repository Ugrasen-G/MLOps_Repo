# Azure Machine Learning Workspace
resource "azurerm_machine_learning_workspace" "ml_workspace" {
  for_each = var.workspace_name
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  application_insights_id = azurerm_application_insights.ml_ai.id
  key_vault_id            = azurerm_key_vault.ml_kv.id
  storage_account_id      = azurerm_storage_account.ml_storage.id

  identity {
    type = "SystemAssigned"
  }

  tags = {
    environment = "dev"
    project     = "mlops"
  }
}
data "azurerm_storage_account" "ml_storage" {
  for_each = var.workspace_name
  name                = each.value.storage_account_name
  resource_group_name = each.value.resource_group_name  
}

data "azurerm_key_vault" "ml_kv" {
  for_each = var.workspace_name
  name                = each.value.key_vault_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_application_insights" "ml_ai" {
  for_each = var.workspace_name
  name                = each.value.application_insights_name
  resource_group_name = each.value.resource_group_name
}

# Azure Machine Learning Workspace
resource "azurerm_machine_learning_workspace" "ml_workspace" {
  for_each = var.workspace_name
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  application_insights_id = data.azurerm_application_insights.ml_ai[each.key].id
  key_vault_id            = data.azurerm_key_vault.ml_kv[each.key].id
  storage_account_id      = data.azurerm_storage_account.ml_storage[each.key].id

  identity {
    type = "SystemAssigned"
  }

  tags = {
    environment = "dev"
    project     = "mlops"
  }
}
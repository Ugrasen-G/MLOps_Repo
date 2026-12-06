module "resource_group" {
    source              = "../../modules/azurerm_resource_group"
    rg-names           = var.rg-names
}

module "storage_account" {
    depends_on          = [module.resource_group]
    source              = "../../modules/azurerm_storage_account"
    storage_account_names = var.storage_account_names
}

module "key_vault" {
    depends_on          = [module.resource_group]
    source              = "../../modules/azurerm_key_vault"
    key_vault_names = var.key_vault_names
}

module "application_insights" {
    depends_on          = [module.resource_group]
    source              = "../../modules/azurerm_application_insights"\
    application_insights_names = var.application_insights_names
}

module "machine_learning_workspace" {
    depends_on          = [module.resource_group, module.storage_account, module.key_vault, module.application_insights]
    source              = "../../modules/azurerm_machine_learning_workspace"
    workspace_name = var.workspace_names
}

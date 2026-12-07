rg-names = {
    rg1 = {
        name     = "MLOps-rg1"
        location = "East US"
    }
}

storage_account_names = {
  storage1 = {
    name                     = "kpmlopsstorage1"
    resource_group_name      = "MLOps-rg1"
    location                 = "East US"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

key_vault_names = {
  kv1 = {
    name                = "kpmlopskeyvault2026"
    location            = "East US"
    resource_group_name = "MLOps-rg1"
    sku_name            = "standard"
  }
}

application_insights_names = {
  ai1 = {
    name                = "kpmlopsappinsights1"
    location            = "East US"
    resource_group_name = "MLOps-rg1"
  }
}

workspace_names = {
  ws1 = {
    name                = "kpmlopsworkspace1"
    location            = "East US"
    resource_group_name = "MLOps-rg1"
    storage_account_name = "kpmlopsstorage1"
    key_vault_name       = "kpmlopskeyvault2026"
    application_insights_name = "kpmlopsappinsights1"
  }
}
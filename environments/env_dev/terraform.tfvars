rg-names = {
    rg1 = {
        name     = "kp-ml-rg1"
        location = "East US"
    }
}

storage-account-names = {
  storage1 = {
    name                     = "kpmlopsstorage1"
    resource_group_name      = "kp-ml-rg1"
    location                 = "East US"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

key-vault-names = {
  kv1 = {
    name                = "kpmlopskeyvault1"
    location            = "East US"
    resource_group_name = "kp-ml-rg1"
    sku_name            = "standard"
  }
}

application-insights-names = {
  ai1 = {
    name                = "kpmlopsappinsights1"
    location            = "East US"
    resource_group_name = "kp-ml-rg1"
  }
}

workspace-names = {
  ws1 = {
    name                = "kpmlopsworkspace1"
    location            = "East US"
    resource_group_name = "kp-ml-rg1"
  }
}
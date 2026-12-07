variable "rg-names" {
    description = "List of resource group names"
    type        = map(object({
        name     = string
        location = string
    }))
}

variable "storage_account_names" {
    description = "List of storage account names"
    type        = map(object({
        name                 = string
        resource_group_name = string
        location             = string
        account_tier         = string
        account_replication_type = string
    }))
}

variable "key_vault_names" {
    description = "List of key vault names"
    type        = map(object({
        name                = string
        location            = string
        resource_group_name = string
        sku_name            = string
    }))
}



variable "application_insights_names" {
    description = "List of application insights names"
    type        = map(object({
        name                = string
        location            = string
        resource_group_name = string
    }))
}

variable "workspace_names" {
    description = "List of Azure Machine Learning workspace names"
    type        = map(object({
        name                = string
        location            = string
        resource_group_name = string
        storage_account_name = string
        key_vault_name       = string   
        application_insights_name = string
    }))
}


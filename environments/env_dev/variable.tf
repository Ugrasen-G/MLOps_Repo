variable "rg-names" {
    description = "List of resource group names"
    type        = map(object({
        name     = string
        location = string
    }))
}

variable "storage-account-names" {
    description = "List of storage account names"
    type        = map(object({
        name                 = string
        resource_group_name = string
        location             = string
        account_tier         = string
        account_replication_type = string
    }))
}

variable "key-vault-names" {
    description = "List of key vault names"
    type        = map(object({
        name                = string
        location            = string
        resource_group_name = string
        sku_name            = string
    }))
}



variable "application-insights-names" {
    description = "List of application insights names"
    type        = map(object({
        name                = string
        location            = string
        resource_group_name = string
    }))
}

variable "workspace-names" {
    description = "List of Azure Machine Learning workspace names"
    type        = map(object({
        name                = string
        location            = string
        resource_group_name = string
    }))
}


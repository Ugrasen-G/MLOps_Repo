variable "rg-names" {
    description = "List of resource group names"
    type        = map(object({
        name     = string
        location = string
    })) 
}

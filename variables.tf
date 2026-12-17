variable "rg_name" {
  description = "Existing resource group name."
  type        = string
}

variable "vnet_name" {
  description = "Name of the azure virtual network"
  type        = string
}

variable "address_space" {
  description = "Address ranges applied to vnet"
  type        = list(string)
}

variable "environment" {
  description = "Deployment environment : tag value"
  type        = string
  validation {
    condition     = contains(["dev", "test", "uat", "stage", "prod"], var.environment)
    error_message = "Environment must be dev, test, uat, stage or prod"
  }
}

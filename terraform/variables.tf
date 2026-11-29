variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "resource_group_name" {
  description = "Azure Resource Group Name"
  type        = string
  default     = "rg-blogging-platform"
}

variable "location" {
  description = "Azure Region"
  type        = string
  default     = "Central India"
}

variable "environment" {
  description = "Deployment Environment"
  type        = string
  default     = "dev"
}

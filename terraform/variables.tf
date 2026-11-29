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

variable "acr_name" {
  description = "Globally unique Azure Container Registry name"
  type        = string
  default     = "bloggingplatformacr2026"
}

variable "aks_cluster_name" {
  description = "Azure Kubernetes Service cluster name"
  type        = string
  default     = "blogging-aks"
}

variable "aks_dns_prefix" {
  description = "AKS DNS prefix"
  type        = string
  default     = "blogging-platform"
}

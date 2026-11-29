output "resource_group_name" {
  description = "Created Azure Resource Group Name"
  value       = azurerm_resource_group.blogging.name
}

output "resource_group_location" {
  description = "Azure Resource Group Location"
  value       = azurerm_resource_group.blogging.location
}

output "resource_group_id" {
  description = "Azure Resource Group ID"
  value       = azurerm_resource_group.blogging.id
}

output "acr_login_server" {
  description = "Azure Container Registry login server"
  value       = azurerm_container_registry.blogging.login_server
}

output "acr_name" {
  description = "Azure Container Registry name"
  value       = azurerm_container_registry.blogging.name
}

output "aks_cluster_name" {
  description = "Azure Kubernetes Service cluster name"
  value       = azurerm_kubernetes_cluster.blogging.name
}

output "aks_kube_config_command" {
  description = "Command to connect to AKS"
  value       = "az aks get-credentials --resource-group ${azurerm_resource_group.blogging.name} --name ${azurerm_kubernetes_cluster.blogging.name}"
}

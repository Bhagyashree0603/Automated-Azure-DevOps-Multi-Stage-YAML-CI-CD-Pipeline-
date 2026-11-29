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

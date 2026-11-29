resource "azurerm_container_registry" "blogging" {
  name                = var.acr_name
  resource_group_name = azurerm_resource_group.blogging.name
  location            = azurerm_resource_group.blogging.location
  sku                 = "Basic"
  admin_enabled       = false

  tags = {
    Project = "Azure DevOps Blogging Platform"
  }
}

resource "azurerm_kubernetes_cluster" "blogging" {
  name                = var.aks_cluster_name
  location            = azurerm_resource_group.blogging.location
  resource_group_name = azurerm_resource_group.blogging.name
  dns_prefix          = var.aks_dns_prefix

  default_node_pool {
    name       = "system"
    node_count = 1
    vm_size    = "Standard_D2s_v3"
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    Project = "Azure DevOps Blogging Platform"
  }
}

resource "azurerm_role_assignment" "aks_acr" {
  principal_id                     = azurerm_kubernetes_cluster.blogging.kubelet_identity[0].object_id
  role_definition_name             = "AcrPull"
  scope                            = azurerm_container_registry.blogging.id
  skip_service_principal_aad_check = true
}

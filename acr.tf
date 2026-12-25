data "azurerm_container_registry" "shared" {
  name                = "acraksplatdev1uaz"
  resource_group_name = "rg-aksplat-shared-dev"
}

resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                = data.azurerm_container_registry.shared.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
}

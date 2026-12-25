resource "azurerm_kubernetes_cluster" "aks" {
  name                = "aks-lonestar-dev"
  location            = azurerm_resource_group.lonestar.location
  resource_group_name = azurerm_resource_group.lonestar.name
  dns_prefix          = "aks-lonestar-dev"

  default_node_pool {
    name       = "system"
    vm_size    = "Standard_D2as_v4"
    node_count = 1

    upgrade_settings {
      max_surge = "10%"
    }
  }

  identity {
    type = "SystemAssigned"
  }
}

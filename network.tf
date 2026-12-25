resource "azurerm_virtual_network" "lonestar" {
  name                = "vnet-lonestar-dev"
  location            = azurerm_resource_group.lonestar.location
  resource_group_name = azurerm_resource_group.lonestar.name
  address_space       = ["10.30.0.0/16"]
}

resource "azurerm_subnet" "aks_nodes" {
  name                 = "snet-aks-nodes"
  resource_group_name  = azurerm_resource_group.lonestar.name
  virtual_network_name = azurerm_virtual_network.lonestar.name
  address_prefixes     = ["10.30.0.0/22"]
}

resource "azurerm_role_assignment" "aks_subnet" {
  scope                = azurerm_subnet.aks_nodes.id
  role_definition_name = "Network Contributor"
  principal_id         = azurerm_kubernetes_cluster.aks.identity[0].principal_id
}

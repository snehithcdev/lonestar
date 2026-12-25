resource "azurerm_kubernetes_cluster" "aks" {
  name                = "aks-lonestar-dev"
  location            = azurerm_resource_group.lonestar.location
  resource_group_name = azurerm_resource_group.lonestar.name
  dns_prefix          = "aks-lonestar-dev"

  default_node_pool {
    name           = "system"
    vm_size        = "Standard_D2as_v4"
    node_count     = 1
    vnet_subnet_id = azurerm_subnet.aks_nodes.id

    upgrade_settings {
      max_surge = "10%"
    }
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    pod_cidr            = "192.168.0.0/16"
    service_cidr        = "172.16.0.0/16"
    dns_service_ip      = "172.16.0.10"
  }
}

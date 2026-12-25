resource "azurerm_kubernetes_cluster" "aks" {
  name                      = "aks-lonestar-dev"
  location                  = azurerm_resource_group.lonestar.location
  resource_group_name       = azurerm_resource_group.lonestar.name
  dns_prefix                = "aks-lonestar-dev"
  local_account_disabled    = true
  oidc_issuer_enabled       = true
  workload_identity_enabled = true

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

  azure_active_directory_role_based_access_control {
    azure_rbac_enabled = true
    tenant_id          = data.azurerm_client_config.current.tenant_id
  }
}

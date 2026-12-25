resource "azurerm_user_assigned_identity" "app" {
  name                = "id-lonestar-app-dev"
  location            = azurerm_resource_group.lonestar.location
  resource_group_name = azurerm_resource_group.lonestar.name
}

resource "azurerm_role_assignment" "app_kv_secrets_user" {
  scope                = azurerm_key_vault.lonestar.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.app.principal_id
}

resource "azurerm_federated_identity_credential" "app" {
  name                      = "fic-aks-lonestar-demo-app-sa"
  user_assigned_identity_id = azurerm_user_assigned_identity.app.id
  audience                  = ["api://AzureADTokenExchange"]
  issuer                    = azurerm_kubernetes_cluster.aks.oidc_issuer_url
  subject                   = "system:serviceaccount:demo:app-sa"
}

output "app_identity_client_id" {
  value = azurerm_user_assigned_identity.app.client_id
}

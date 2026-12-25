resource "azurerm_key_vault" "lonestar" {
  name                       = "kv-lonestar-dev-rs"
  location                   = azurerm_resource_group.lonestar.location
  resource_group_name        = azurerm_resource_group.lonestar.name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  rbac_authorization_enabled = true
  soft_delete_retention_days = 7
  purge_protection_enabled   = false
}

resource "azurerm_role_assignment" "kv_admins_secrets_officer" {
  scope                = azurerm_key_vault.lonestar.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = var.aks_admin_group_object_id
}

resource "azurerm_resource_group" "lonestar" {
  name     = "rg-lonestar-dev"
  location = "eastus"
  tags     = { project = "lonestar", managed_by = "terraform" }
}

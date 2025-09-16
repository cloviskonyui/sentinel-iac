data "azurerm_client_config" "current" {}

resource "azurerm_sentinel_data_connector_azure_activity_logs" "az_activity" {
  count        = var.enable_azure_activity ? 1 : 0
  name         = "azure-activity"
  workspace_id = var.workspace_id
}

resource "azurerm_sentinel_data_connector_azure_active_directory" "aad_signin" {
  count        = var.enable_aad_signin ? 1 : 0
  name         = "aad-signin"
  workspace_id = var.workspace_id
}

resource "azurerm_sentinel_data_connector_office_365" "o365" {
  count              = var.enable_o365 ? 1 : 0
  name               = "o365"
  workspace_id       = var.workspace_id
  tenant_id          = data.azurerm_client_config.current.tenant_id
  exchange_enabled   = true
  sharepoint_enabled = true
  teams_enabled      = true
}

resource "azurerm_sentinel_data_connector_azure_advanced_threat_protection" "mde" {
  count        = var.enable_mde ? 1 : 0
  name         = "mde"
  workspace_id = var.workspace_id
}

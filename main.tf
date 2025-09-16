resource "azurerm_resource_group" "core" {
  name     = var.rg_name
  location = var.location
}

module "log_analytics" {
  source          = "./modules/log_analytics"
  rg_name         = azurerm_resource_group.core.name
  location        = var.location
  project_name    = var.project_name
  sku             = var.law_sku
  retention_days  = var.retention_days
}

module "sentinel" {
  source       = "./modules/sentinel"
  rg_name      = azurerm_resource_group.core.name
  workspace_id = module.log_analytics.workspace_id
}

module "connectors" {
  source                 = "./modules/connectors"
  rg_name                = azurerm_resource_group.core.name
  workspace_id           = module.log_analytics.workspace_id
  enable_azure_activity  = var.enable_azure_activity
  enable_aad_signin      = var.enable_aad_signin
  enable_o365            = var.enable_o365
  enable_mde             = var.enable_mde
}

module "automation" {
  source    = "./modules/automation"
  rg_name   = azurerm_resource_group.core.name
  location  = var.location
  la_name   = module.log_analytics.workspace_name
}

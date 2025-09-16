resource "azurerm_log_analytics_workspace" "this" {
  name                = "law-${var.project_name}"
  location            = var.location
  resource_group_name = var.rg_name
  sku                 = var.sku
  retention_in_days   = var.retention_days
}

output "workspace_id"   { value = azurerm_log_analytics_workspace.this.id }
output "workspace_name" { value = azurerm_log_analytics_workspace.this.name }

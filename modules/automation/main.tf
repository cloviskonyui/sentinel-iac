resource "azurerm_automation_account" "this" {
  name                = "aa-${var.la_name}"
  location            = var.location
  resource_group_name = var.rg_name
  sku_name            = "Basic"
}

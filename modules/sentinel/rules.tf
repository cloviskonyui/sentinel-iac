resource "azurerm_sentinel_alert_rule_scheduled" "signins_from_new_country" {
  name                       = "SignIns from New Country (Tuned)"
  log_analytics_workspace_id = var.workspace_id
  display_name               = "SignIns from New Country (Tuned)"
  query                      = file("${path.module}/queries/signins_new_country.kql")
  severity                   = "Medium"
  query_frequency            = "P1D"
  query_period               = "P7D"
  trigger_operator           = "GreaterThan"
  trigger_threshold          = 0
  suppression_duration       = "PT12H"
  suppression_enabled        = true
  tactics                    = ["InitialAccess"]
  techniques                 = ["T1078"]
}

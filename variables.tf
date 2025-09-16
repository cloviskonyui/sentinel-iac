variable "location"        { type = string  default = "canadaeast" }
variable "project_name"    { type = string  default = "sentinel" }
variable "rg_name"         { type = string  default = "rg-secops-core" }
variable "kv_name"         { type = string  default = "kv-secops-core" }
variable "law_sku"         { type = string  default = "PerGB2018" }
variable "retention_days"  { type = number  default = 30 }

variable "enable_azure_activity" { type = bool default = true }
variable "enable_aad_signin"     { type = bool default = true }
variable "enable_o365"           { type = bool default = true }
variable "enable_mde"            { type = bool default = true }

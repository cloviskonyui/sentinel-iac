terraform {
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "cloviskonyui"
    workspaces { name = "sentinel-iac" }
  }
}

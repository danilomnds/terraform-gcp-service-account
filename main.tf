resource "google_service_account" "sa" {
  account_id                   = var.account_id
  display_name                 = var.display_name == null ? var.account_id : var.display_name
  description                  = var.description
  disabled                     = var.disabled
  project                      = var.project
  create_ignore_already_exists = var.create_ignore_already_exists
}
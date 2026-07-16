resource "google_service_account" "sa" {
  account_id                   = var.account_id
  display_name                 = var.display_name == null ? var.account_id : var.display_name
  description                  = var.description
  disabled                     = var.disabled
  project                      = var.project
  create_ignore_already_exists = var.create_ignore_already_exists
  deletion_policy              = var.deletion_policy
}

resource "google_service_account_iam_member" "viewer" {
  depends_on         = [google_service_account.sa]
  for_each           = { for member in var.members : member => member }
  service_account_id = google_service_account.sa.name
  role               = "roles/iam.serviceAccountViewer"
  member             = each.value
}

resource "google_service_account_iam_member" "key_admin" {
  depends_on         = [google_service_account.sa]
  for_each           = { for member in var.key_admin_members : member => member if var.key_admin_role }
  service_account_id = google_service_account.sa.name
  role               = "roles/iam.serviceAccountKeyAdmin"
  member             = each.value
}

resource "google_service_account_iam_member" "token_creator" {
  depends_on         = [google_service_account.sa]
  for_each           = { for member in var.token_creator_members : member => member if var.token_creator_role }
  service_account_id = google_service_account.sa.name
  role               = "roles/iam.serviceAccountTokenCreator"
  member             = each.value
}
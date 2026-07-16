variable "account_id" {
  type = string
}

variable "display_name" {
  type    = string
  default = null
}

variable "description" {
  type = string
}

variable "disabled" {
  type    = bool
  default = false
}

variable "project" {
  type = string
}

variable "create_ignore_already_exists" {
  type    = bool
  default = false
}

variable "deletion_policy" {
  type        = string
  default     = "DELETE"
  description = "Policy for handling service account deletion. Valid values are DELETE, PREVENT, and ABANDON."
}

variable "members" {
  type        = list(string)
  default     = []
  description = "List of members (users/groups) who will be granted the Service Account Viewer role."
}

variable "key_admin_role" {
  type        = bool
  default     = false
  description = "Whether to grant the Service Account Key Admin role to the specified key_admin_members."
}

variable "key_admin_members" {
  type        = list(string)
  default     = []
  description = "List of members (users/groups) who will be granted the Service Account Key Admin role."
}

variable "token_creator_role" {
  type        = bool
  default     = false
  description = "Whether to grant the Service Account Token Creator role to the specified token_creator_members."
}

variable "token_creator_members" {
  type        = list(string)
  default     = []
  description = "List of members (users/groups) who will be granted the Service Account Token Creator role."
}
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
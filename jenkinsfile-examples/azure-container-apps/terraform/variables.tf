variable "location" {
  type        = string
  description = "Azure region."
  default     = "westeurope"
}

variable "name_prefix" {
  type        = string
  description = "Globally unique lowercase resource prefix."
  default     = "eddydeliverylab"

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{4,17}$", var.name_prefix))
    error_message = "name_prefix must contain 5-18 lowercase alphanumeric characters."
  }
}

variable "image_tag" {
  type        = string
  description = "Immutable image tag published by the delivery pipeline."
  default     = "latest"
}

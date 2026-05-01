variable "subscription_id" {
  type        = string
  description = "Azure subscription id."
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "eastus"
}

variable "project_name" {
  type        = string
  default     = "eshop"
  description = "Short  project name used in resource names."
}

variable "node_count" {
  type        = number
  default     = 2
  description = "number of nodes created"
}

variable "node_vm_size" {
  type    = string
  default = "Standard_D4s_v4"
}

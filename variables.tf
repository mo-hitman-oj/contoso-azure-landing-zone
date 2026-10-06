variable "prefix" {
  description = "Name prefix for all resources"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, test, prod)"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region. UAE North only."
  type        = string
  default     = "uaenorth"
}

variable "address_space" {
  description = "VNet address space"
  type        = list(string)
  default     = ["10.40.0.0/16"]
}

variable "aks_node_count" {
  type    = number
  default = 3
}

variable "aks_vm_size" {
  type    = string
  default = "Standard_D4s_v5"
}

variable "tags" {
  type    = map(string)
  default = {}
}

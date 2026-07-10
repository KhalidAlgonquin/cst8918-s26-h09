variable "label_prefix" {
  description = "Prefix used to name Azure resources"
  type        = string
}

variable "location" {
  description = "Azure region where resources will be deployed"
  type        = string
  default     = "canadacentral"
}

variable "vm_size" {
  description = "Virtual machine size for the AKS system node pool"
  type        = string
  default     = "Standard_B4as_v2"
}

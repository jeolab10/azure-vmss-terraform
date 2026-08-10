variable "resource_group_name" {
  type        = string
  description = "Azure resource group"
  default     = "rg-prod-vmss-web"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "Canada Central"
}

variable "vnet_name" {
  type    = string
  default = "vnet-prod-web"
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.10.0.0/16"]
}

variable "subnet_name" {
  type    = string
  default = "snet-web"
}

variable "subnet_address_prefix" {
  type    = list(string)
  default = ["10.10.1.0/24"]
}

variable "vmss_name" {
  type    = string
  default = "vmss-prod-web"
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}

variable "minimum_instances" {
  type    = number
  default = 2
}

variable "maximum_instances" {
  type    = number
  default = 5
}

variable "ssh_public_key_path" {
  type        = string
  description = "Path to SSH public key"
  default     = "C:/Users/Jeolab/.ssh/id_ed25519.pub"
}
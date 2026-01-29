variable "location" {
  type    = string
  default = "Norway East"
}



variable "vm_size" {
  description = "Tamaño de la máquina virtual"
  type        = string
  default     = "Standard_B2ats_v2"
}

variable "subnet_address_prefix" {
  description = "Prefijo de direcciones de la subred"
  type        = string
  default     = "10.0.1.0/24"
}

variable "resource_group_name" {
  description = "PruebaTerraform"
  type        = string
  default     = "testjg-rg"
}
variable "public_ip" {
  type    = string
  default = ""
}

variable "my_local_ip" {
  type    = string
  default = "81.40.251.122"

}


variable "admin_username" {
  description = "Usuario administrador de la VM"
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  description = "Password del usuario admin"
  type        = string
  sensitive   = true
}
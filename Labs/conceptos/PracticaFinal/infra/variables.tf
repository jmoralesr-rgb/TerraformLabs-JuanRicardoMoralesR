variable "vm_size" {
  description = "Tamaño de la máquina virtual"
  type        = string
}

variable "subnet_id" {
  description = "ID de la subnet"
  type        = string
}

variable "rg_name" {
  description = "Nombre del Resource Group"
  type        = string
}

variable "res_location" {
  description = "Región de los recursos"
  type        = string
}

variable "tags" {
  description = "Etiquetas comunes"
  type        = map(string)
}
variable "image_sku" {
  description = "SKU de la imagen Ubuntu"
  type        = string
}

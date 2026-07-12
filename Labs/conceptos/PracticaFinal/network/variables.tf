variable "vnet_cidr" {
  description = "CIDR de la red virtual"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR de la subred"
  type        = string
}

variable "tags" {
  description = "Etiquetas comunes"
  type        = map(string)
}

variable "res_location" {
  description = "Región de los recursos"
  type        = string
}

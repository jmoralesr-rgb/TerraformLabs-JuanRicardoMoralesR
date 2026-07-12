variable "location" {
  description = "Región de Azure por workspace"
  type        = map(string)

  default = {
    dev  = "centralus"
    prod = "southcentralus"
  }
}

variable "vm_size" {
  description = "Tamaño de VM por workspace"
  type        = map(string)

  default = {
    dev  = "Standard_D2s_v4"
    prod = "Standard_B2pls_v2"
  }
}

variable "vnet_cidr" {
  description = "CIDR de la red virtual por workspace"
  type        = map(string)

  default = {
    dev  = "10.0.0.0/24"
    prod = "10.1.0.0/24"
  }
}

variable "subnet_cidr" {
  description = "CIDR de la subred por workspace"
  type        = map(string)

  default = {
    dev  = "10.0.0.0/28"
    prod = "10.1.0.0/28"
  }
}

variable "tags" {
  description = "Etiquetas comunes"
  type        = map(string)

  default = {
    owner = "Juan Morales"
  }
}
variable "image_sku" {
  description = "SKU de imagen Ubuntu por workspace"
  type        = map(string)

  default = {
    dev  = "22_04-lts-gen2"
    prod = "22_04-lts-arm64"
  }
}
variable "location" {
  type = map(string)
  default = {
    "segundo" = "centralus"
    "tercero" = "westus"
  }
}

variable "replication" {
  type = map(string)
  default = {
    "segundo" = "LRS"
    "tercero" = "GRS"
  }
}
resource "random_string" "random" {
    length = var.in-length
    special = true
    override_special = "/@$%"
  
}
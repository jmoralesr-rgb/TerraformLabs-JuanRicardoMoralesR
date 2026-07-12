resource "local_file" "archivo" {
  filename        = var.filename
  file_permission = "0700"
  content         = "contenido 123l"

  lifecycle {
    #create_before_destroy = true
    #prevent_destroy = true
    ignore_changes = [content]
  }
}
moved {
  from = local_file.file
  to   = local_file.archivo
}


module "storage_demo" {
  source       = "./modules"
  
  # La función lookup extraerá el valor dependiendo de la key proporcionada 
  # (en este caso, terraform.workspace "segundo" o "tercero")
  res_location = lookup(var.location, terraform.workspace)
  repl_type    = lookup(var.replication, terraform.workspace)
}
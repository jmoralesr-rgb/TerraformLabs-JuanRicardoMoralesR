locals {
  filename = "test.txt"
}

module "file-module" {
  source = "./file-module"
  in-filename = local.filename
  in-content = "archivo #1 ${module.random-module.out-random}"
  in-permission = 400
}
module "file-module-dos" {
  source = "./file-module"
  in-filename = "dos.txt"
  in-content = "archivo #2 ${module.random-module.out-random}"
  in-permission = 600
}

#output "archivo-dos" {
 # value       = module.file-module-dos.out-filename
#}

module "random-module" {
source = "./random"
in-length = 15  
}
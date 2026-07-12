module "network" {
  source = "./network"

  res_location = lookup(var.location, terraform.workspace)
  vnet_cidr    = lookup(var.vnet_cidr, terraform.workspace)
  subnet_cidr  = lookup(var.subnet_cidr, terraform.workspace)
  tags         = var.tags
}

module "infra" {
  source = "./infra"

  vm_size      = lookup(var.vm_size, terraform.workspace)
  image_sku    = lookup(var.image_sku, terraform.workspace)
  subnet_id    = module.network.subnet_id
  rg_name      = module.network.rg_name
  res_location = lookup(var.location, terraform.workspace)
  tags         = var.tags
}

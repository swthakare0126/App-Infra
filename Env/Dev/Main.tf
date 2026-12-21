
module "resource" {
  source = "../../Module/Resouce_group"
  rgs    = var.resource_groups
}

module "vnet" {
  source     = "../../Module/Vnet"
  depends_on = [module.resource]
  vnets      = var.vnets
}

module "subnet" {
  source     = "../../Module/subnet"
  depends_on = [module.vnet]
  subnets    = var.subnets
}

module "vm" {
  source = "../../Module/VM"
  vms = {
    for k, v in var.vms : k => merge(v, {
      subnet_id = module.subnet.subnet_ids[v.subnet_key]
    })
  }
}
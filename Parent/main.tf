module "RG" {
  source = "../Child/RGs"
  RG     = var.rg
}
module "Vnet" {
  depends_on = [module.RG]
  source     = "../Child/Vnets"
  Vnet       = var.vnet
}
module "Subnet" {
  depends_on = [module.Vnet]
  source     = "../Child/Subnets"
  Subnet     = var.subnet
}
module "NIC" {
  depends_on = [module.Subnet, module.Vnet]
  source     = "../Child/NICs"
  NIC        = var.nic
}
module "VM" {
  depends_on = [module.NIC]
  source     = "../Child/VMs"
  VM         = var.vm
}
module "rg" {
  source = "../../Module/rg"
  rgvar  = var.rgvar

}

module "vnet" {
  depends_on = [module.rg]
  source     = "../../Module/vnet"
  vnetvar    = var.vnetvar

}

module "subnet" {
  depends_on = [module.vnet]
  source     = "../../Module/subnet"
  subvar     = var.subvar

}

module "pip" {
  depends_on = [module.rg]
  source     = "../../Module/pip"
  pipvar     = var.pipvar

}


module "nic" {
  depends_on = [module.rg, module.vnet, module.subnet]
  source     = "../../Module/nic"
  nicvar     = var.nicvar

}





module "vm" {
  depends_on = [module.nic]
  source     = "../../Module/vm"
  vmvar      = var.vmvar

}

module "bastion" {
  depends_on = [module.subnet, module.pip]
  source     = "../../Module/bastian"
  bastionvar = var.bastionvar

}


module "nsg" {
  depends_on = [module.nic]
  source     = "../../Module/nsg"
  nsgvar     = var.nsgvar

}

module "keyvault" {
  depends_on = [module.rg]
  source     = "../../Module/key vault"
  keyvar     = var.keyvar

}
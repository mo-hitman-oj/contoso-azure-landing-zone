locals {
  name = "${var.prefix}-${var.environment}"
  tags = merge(var.tags, { environment = var.environment, managed_by = "terraform" })
}

resource "azurerm_resource_group" "core" {
  name     = "rg-${local.name}-core"
  location = var.location
  tags     = local.tags
}

module "log_analytics" {
  source              = "./modules/log-analytics"
  name                = "log-${local.name}"
  resource_group_name = azurerm_resource_group.core.name
  location            = "eastus" # workspace quota issue in uaenorth, move back later
  tags                = local.tags
}

module "network" {
  source              = "./modules/network"
  name                = local.name
  resource_group_name = azurerm_resource_group.core.name
  location            = var.location
  address_space       = var.address_space
  tags                = local.tags
}

module "storage" {
  source              = "./modules/storage"
  name                = replace("st${var.prefix}${var.environment}", "-", "")
  resource_group_name = azurerm_resource_group.core.name
  location            = var.location
  tags                = local.tags
}

module "keyvault" {
  source                     = "./modules/keyvault"
  name                       = "kv-${local.name}"
  resource_group_name        = azurerm_resource_group.core.name
  location                   = var.location
  log_analytics_workspace_id = module.log_analytics.workspace_id
  tags                       = local.tags
}

module "aks" {
  source                     = "./modules/aks"
  name                       = "aks-${local.name}"
  resource_group_name        = azurerm_resource_group.core.name
  location                   = var.location
  subnet_id                  = module.network.aks_subnet_id
  node_count                 = var.aks_node_count
  vm_size                    = var.aks_vm_size
  log_analytics_workspace_id = module.log_analytics.workspace_id
  tags                       = local.tags
}

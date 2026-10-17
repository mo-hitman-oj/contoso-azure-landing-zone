output "resource_group_name" {
  value = azurerm_resource_group.core.name
}

output "vnet_id" {
  value = module.network.vnet_id
}

output "storage_account_name" {
  value = module.storage.account_name
}

output "key_vault_uri" {
  value = module.keyvault.vault_uri
}

output "aks_cluster_name" {
  value = module.aks.cluster_name
}

output "log_analytics_workspace_id" {
  value = module.log_analytics.workspace_id
}

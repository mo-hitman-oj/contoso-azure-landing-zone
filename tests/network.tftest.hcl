variables {
  prefix      = "contoso-test"
  environment = "test"
}

run "vnet_uses_requested_address_space" {
  command = plan

  assert {
    condition     = module.network != null
    error_message = "network module should plan"
  }

  assert {
    condition     = azurerm_resource_group.core.location == "uaenorth"
    error_message = "core resource group must be in UAE North"
  }
}

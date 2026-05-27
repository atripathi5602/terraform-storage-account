
resource "azurerm_resource_group" "rg" {
  for_each = var.resource_group
  name     = each.value.name
  location = each.value.location
}

resource "azurerm_storage_account" "sg" {
  depends_on               = [azurerm_resource_group.rg]
  for_each                 = var.storage_account
  name                     = each.value.name
  location                 = each.value.location
  resource_group_name      = each.value.resource_group_name
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
}


resource "azurerm_storage_container" "stc" {
  depends_on            = [azurerm_storage_account.sg]
  for_each              = var.storage_container
  name                  = each.value.name
  storage_account_id    = azurerm_storage_account.sg[each.key].id
  container_access_type = "private"
}

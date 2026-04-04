resource "azurerm_resource_group" "resource"{
    name = infraavi_rg
    location = eastus

}

resource "azurerm_storage_group" "storage2"{
    name = storage22
    resource_group_name = azurerm_resource_group.resource.name
location = azurerm_resource_group.resource.location
account_tier = "standard"
account_replication_tyoe = "GRS"

}

resource "azurerm_storage_container" "container2"{
  name = contavi2
  storage_account_id = azurerm_storage_account.storage2.id
}

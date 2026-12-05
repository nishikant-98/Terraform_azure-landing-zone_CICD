resource "azurerm_resource_group" "projectRG" {
  for_each = var.Rg
  name     = each.value.name
  location = each.value.location
}

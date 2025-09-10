resource "azurerm_virtual_network_gateway" "vpn_gateway" {
  name                = var.vpn_name
  location            = var.location
  resource_group_name = "XInfra"

  type     = var.gateway_type
  vpn_type = var.vpn_type
  sku      = var.sku

  generation = var.vpn_generation

  ip_configuration {
    name                          = "default"
    public_ip_address_id          = var.public_ip_id
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = var.subnet_id
  }
}

resource "azurerm_virtual_network_gateway_connection" "vpn_connection" {
  name                = var.connection_name
  location            = var.location
  resource_group_name = "XInfra"

  type                        = var.connection_type
  virtual_network_gateway_id  = azurerm_virtual_network_gateway.vpn_gateway.id
  local_network_gateway_id    = var.existing_local_network_gateway_id

  shared_key = var.shared_key

  depends_on = [azurerm_virtual_network_gateway.vpn_gateway]
}
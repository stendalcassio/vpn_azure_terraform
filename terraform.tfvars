subscription_id = "xxxxxxxx-xxxxxxxx-xxxxxxxx-xxxxxxxx"
client_id       = "xxxxxxxx-xxxxxxxx-xxxxxxxx-xxxxxxxx"
client_secret   = "xxxxxxxx-xxxxxxxx-xxxxxxxx-xxxxxxxx"
tenant_id       = "xxxxxxxx-xxxxxxxx-xxxxxxxx-xxxxxxxx"

location        = "brazilsouth"
vpn_name        = "VNG_s2s"
gateway_type    = "Vpn"
sku             = "VpnGw1"
vpn_type        = "RouteBased"
vpn_generation  = "Generation1"

subnet_id       = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
public_ip_id    = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"

# VPN Connection configuration
connection_name = "Example_Connection"
connection_type = "IPsec"
shared_key      = "xxxxxxxx-xxxxxxxx-xxxxxxxx-xxxxxxxx"

existing_local_network_gateway_id = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
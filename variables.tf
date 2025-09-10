variable "subscription_id" {}
variable "client_id" {}
variable "client_secret" {}
variable "tenant_id" {}

variable "location" {
  default = "brazilsouth"
}

variable "vpn_name" {
  default = "VNG_s2s"
}

variable "gateway_type" {
  default = "Vpn"
}

variable "sku" {
  default = "VpnGw1"
}

variable "vpn_type" {
  default = "RouteBased"
}

variable "vpn_generation" {
  default = "Generation1"
}

variable "subnet_id" {
  description = "ID do subnet GatewaySubnet existente"
}

variable "public_ip_id" {
  description = "ID do Public IP existente"
}

# VPN Connection variables
variable "connection_name" {
  description = "Nome da conexão VPN"
  default     = "Example_Connection"
}

variable "connection_type" {
  description = "Tipo de conexão VPN"
  default     = "IPsec"
}

variable "shared_key" {
  description = "Chave compartilhada para a conexão VPN"
  type        = string
  sensitive   = true
}

variable "existing_local_network_gateway_id" {
  description = "ID do Local Network Gateway existente"
  type        = string
}

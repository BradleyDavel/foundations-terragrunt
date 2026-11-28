# Upstream: https://github.com/terraform-google-modules/terraform-google-lb-http/tree/v14.3.0/modules/dynamic_backends
# Commit: aa5991c527901391e690bae9b5edecec71930f4b
module "label" {
  source          = "../../custom/terraform-gcp-label"
  context         = var.naming_context
  name            = coalesce(var.name, try(var.naming_context.name, null), "http-load-balancer")
  labels          = coalesce(var.labels, {})
  id_length_limit = 63
  include_tenant  = false
}

module "resource" {
  source                          = "../upstream/terraform-google-lb-http/modules/dynamic_backends"
  count                           = module.label.enabled ? 1 : 0
  project                         = var.project
  name                            = module.label.id
  create_address                  = var.create_address
  address                         = var.address
  enable_ipv6                     = var.enable_ipv6
  create_ipv6_address             = var.create_ipv6_address
  ipv6_address                    = var.ipv6_address
  firewall_networks               = var.firewall_networks
  firewall_projects               = var.firewall_projects
  target_tags                     = var.target_tags
  target_service_accounts         = var.target_service_accounts
  backends                        = var.backends
  create_url_map                  = var.create_url_map
  url_map                         = var.url_map
  http_forward                    = var.http_forward
  ssl                             = var.ssl
  create_ssl_certificate          = var.create_ssl_certificate
  ssl_certificates                = var.ssl_certificates
  private_key                     = var.private_key
  certificate                     = var.certificate
  managed_ssl_certificate_domains = var.managed_ssl_certificate_domains
  certificate_map                 = var.certificate_map
  ssl_policy                      = var.ssl_policy
  quic                            = var.quic
  edge_security_policy            = var.edge_security_policy
  security_policy                 = var.security_policy
  https_redirect                  = var.https_redirect
  random_certificate_suffix       = var.random_certificate_suffix
  labels                          = module.label.labels
  load_balancing_scheme           = var.load_balancing_scheme
  network                         = var.network
  server_tls_policy               = var.server_tls_policy
  http_port                       = var.http_port
  https_port                      = var.https_port
  http_keep_alive_timeout_sec     = var.http_keep_alive_timeout_sec
}

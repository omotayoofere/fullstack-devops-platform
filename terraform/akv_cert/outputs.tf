output "appgw_cert_secret_id" {
  value = module.azure_keyvault_cert.appgw_cert_secret_id
  sensitive = true
}

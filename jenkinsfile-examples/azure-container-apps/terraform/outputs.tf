output "application_url" {
  value       = "https://${azurerm_container_app.this.latest_revision_fqdn}"
  description = "Public application URL."
}

output "registry_login_server" {
  value       = azurerm_container_registry.this.login_server
  description = "Target registry for pipeline image publication."
}

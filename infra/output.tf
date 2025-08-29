output "webapp_name" { value = azurerm_windows_web_app.app.name }
output "webapp_url"  { value = "https://${azurerm_windows_web_app.app.default_hostname}" }

output "load_balancer_public_ip" {
  description = "Public IP of the web application"
  value       = azurerm_public_ip.lb.ip_address
}

output "website_url" {
  description = "URL of the scalable web application"
  value       = "http://${azurerm_public_ip.lb.ip_address}"
}

output "vmss_name" {
  value = azurerm_linux_virtual_machine_scale_set.web.name
}

output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}
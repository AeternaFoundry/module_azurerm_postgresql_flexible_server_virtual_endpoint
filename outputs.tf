output "postgresql_flexible_server_virtual_endpoints_id" {
  description = "Map of id values across all postgresql_flexible_server_virtual_endpoints, keyed the same as var.postgresql_flexible_server_virtual_endpoints except keys with no id are omitted"
  value       = { for k, v in azurerm_postgresql_flexible_server_virtual_endpoint.postgresql_flexible_server_virtual_endpoints : k => v.id if v.id != null && length(v.id) > 0 }
}
output "postgresql_flexible_server_virtual_endpoints_name" {
  description = "Map of name values across all postgresql_flexible_server_virtual_endpoints, keyed the same as var.postgresql_flexible_server_virtual_endpoints except keys with no name are omitted"
  value       = { for k, v in azurerm_postgresql_flexible_server_virtual_endpoint.postgresql_flexible_server_virtual_endpoints : k => v.name if v.name != null && length(v.name) > 0 }
}
output "postgresql_flexible_server_virtual_endpoints_replica_server_id" {
  description = "Map of replica_server_id values across all postgresql_flexible_server_virtual_endpoints, keyed the same as var.postgresql_flexible_server_virtual_endpoints except keys with no replica_server_id are omitted"
  value       = { for k, v in azurerm_postgresql_flexible_server_virtual_endpoint.postgresql_flexible_server_virtual_endpoints : k => v.replica_server_id if v.replica_server_id != null && length(v.replica_server_id) > 0 }
}
output "postgresql_flexible_server_virtual_endpoints_source_server_id" {
  description = "Map of source_server_id values across all postgresql_flexible_server_virtual_endpoints, keyed the same as var.postgresql_flexible_server_virtual_endpoints except keys with no source_server_id are omitted"
  value       = { for k, v in azurerm_postgresql_flexible_server_virtual_endpoint.postgresql_flexible_server_virtual_endpoints : k => v.source_server_id if v.source_server_id != null && length(v.source_server_id) > 0 }
}
output "postgresql_flexible_server_virtual_endpoints_type" {
  description = "Map of type values across all postgresql_flexible_server_virtual_endpoints, keyed the same as var.postgresql_flexible_server_virtual_endpoints except keys with no type are omitted"
  value       = { for k, v in azurerm_postgresql_flexible_server_virtual_endpoint.postgresql_flexible_server_virtual_endpoints : k => v.type if v.type != null && length(v.type) > 0 }
}


output "directory_service_ip_routes_exclusives_directory_id" {
  description = "Map of directory_id values across all directory_service_ip_routes_exclusives, keyed the same as var.directory_service_ip_routes_exclusives except keys with no directory_id are omitted"
  value       = { for k, v in aws_directory_service_ip_routes_exclusive.directory_service_ip_routes_exclusives : k => v.directory_id if v.directory_id != null && length(v.directory_id) > 0 }
}
output "directory_service_ip_routes_exclusives_ip_route" {
  description = "Map of ip_route values across all directory_service_ip_routes_exclusives, keyed the same as var.directory_service_ip_routes_exclusives except keys with no ip_route are omitted"
  value       = { for k, v in aws_directory_service_ip_routes_exclusive.directory_service_ip_routes_exclusives : k => v.ip_route if v.ip_route != null && length(v.ip_route) > 0 }
}
output "directory_service_ip_routes_exclusives_region" {
  description = "Map of region values across all directory_service_ip_routes_exclusives, keyed the same as var.directory_service_ip_routes_exclusives except keys with no region are omitted"
  value       = { for k, v in aws_directory_service_ip_routes_exclusive.directory_service_ip_routes_exclusives : k => v.region if v.region != null && length(v.region) > 0 }
}
output "directory_service_ip_routes_exclusives_update_security_group_for_directory_controllers" {
  description = "Map of update_security_group_for_directory_controllers values across all directory_service_ip_routes_exclusives, keyed the same as var.directory_service_ip_routes_exclusives except keys with no update_security_group_for_directory_controllers are omitted"
  value       = { for k, v in aws_directory_service_ip_routes_exclusive.directory_service_ip_routes_exclusives : k => v.update_security_group_for_directory_controllers if v.update_security_group_for_directory_controllers != null }
}


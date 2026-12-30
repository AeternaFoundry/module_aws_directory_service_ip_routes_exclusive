variable "directory_service_ip_routes_exclusives" {
  description = <<EOT
Map of directory_service_ip_routes_exclusives, attributes below
Required:
    - directory_id
Optional:
    - region
    - update_security_group_for_directory_controllers
    - ip_route (block):
        - cidr_ip (optional)
        - cidr_ipv6 (optional)
        - description (optional)
    - timeouts (block):
        - create (optional)
        - update (optional)
EOT

  type = map(object({
    directory_id                                    = string
    region                                          = optional(string)
    update_security_group_for_directory_controllers = optional(bool)
    ip_route = optional(list(object({
      cidr_ip     = optional(string)
      cidr_ipv6   = optional(string)
      description = optional(string)
    })))
    timeouts = optional(object({
      create = optional(string)
      update = optional(string)
    }))
  }))
}


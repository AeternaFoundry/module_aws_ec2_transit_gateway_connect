variable "ec2_transit_gateway_connects" {
  description = <<EOT
Map of ec2_transit_gateway_connects, attributes below
Required:
    - transit_gateway_id
    - transport_attachment_id
Optional:
    - protocol
    - region
    - tags
    - tags_all
    - transit_gateway_default_route_table_association
    - transit_gateway_default_route_table_propagation
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    transit_gateway_id                              = string
    transport_attachment_id                         = string
    protocol                                        = optional(string)
    region                                          = optional(string)
    tags                                            = optional(map(string))
    tags_all                                        = optional(map(string))
    transit_gateway_default_route_table_association = optional(bool)
    transit_gateway_default_route_table_propagation = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


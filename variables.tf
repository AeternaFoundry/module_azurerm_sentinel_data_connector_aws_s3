variable "sentinel_data_connector_aws_s3s" {
  description = <<EOT
Map of sentinel_data_connector_aws_s3s, attributes below
Required:
    - aws_role_arn
    - destination_table
    - log_analytics_workspace_id
    - name
    - sqs_urls
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    aws_role_arn               = string
    destination_table          = string
    log_analytics_workspace_id = string
    name                       = string
    sqs_urls                   = list(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.sentinel_data_connector_aws_s3s : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_data_connector_aws_s3s : (
        can(regex("^(/[^/]+/[^/]+)+$", v.log_analytics_workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_data_connector_aws_s3s : (
        length(v.destination_table) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_data_connector_aws_s3s : (
        alltrue([for x in v.sqs_urls : length(x) > 0])
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


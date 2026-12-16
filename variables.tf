variable "managed_devops_pools" {
  description = <<EOT
Map of managed_devops_pools, attributes below
Required:
    - dev_center_project_id
    - location
    - maximum_concurrency
    - name
    - resource_group_name
    - azure_devops_organization (block):
        - organization (required, block):
            - parallelism (required)
            - projects (optional)
            - url (required)
        - permission (optional, block):
            - administrator_account (optional, block):
                - groups (optional)
                - users (optional)
            - kind (required)
    - virtual_machine_scale_set_fabric (block):
        - image (required, block):
            - aliases (optional)
            - buffer (optional)
            - id (optional)
            - well_known_image_name (optional)
        - os_disk_storage_account_type (optional)
        - security (optional, block):
            - interactive_logon_enabled (optional)
            - key_vault_management (optional, block):
                - certificate_store_location (optional)
                - certificate_store_name (optional)
                - key_export_enabled (optional)
                - key_vault_certificate_ids (required)
        - sku_name (required)
        - storage (optional, block):
            - caching (optional)
            - disk_size_in_gb (required)
            - drive_letter (optional)
            - storage_account_type (optional)
        - subnet_id (optional)
Optional:
    - tags
    - work_folder
    - identity (block):
        - identity_ids (required)
        - type (required)
    - stateful_agent (block):
        - automatic_resource_prediction (optional, block):
            - prediction_preference (optional)
        - grace_period_time_span (optional)
        - manual_resource_prediction (optional, block):
            - all_week_schedule (optional)
            - friday_schedule (optional, block):
                - count (required)
                - time (required)
            - monday_schedule (optional, block):
                - count (required)
                - time (required)
            - saturday_schedule (optional, block):
                - count (required)
                - time (required)
            - sunday_schedule (optional, block):
                - count (required)
                - time (required)
            - thursday_schedule (optional, block):
                - count (required)
                - time (required)
            - time_zone_name (optional)
            - tuesday_schedule (optional, block):
                - count (required)
                - time (required)
            - wednesday_schedule (optional, block):
                - count (required)
                - time (required)
        - maximum_agent_lifetime (optional)
    - stateless_agent (block):
        - automatic_resource_prediction (optional, block):
            - prediction_preference (optional)
        - manual_resource_prediction (optional, block):
            - all_week_schedule (optional)
            - friday_schedule (optional, block):
                - count (required)
                - time (required)
            - monday_schedule (optional, block):
                - count (required)
                - time (required)
            - saturday_schedule (optional, block):
                - count (required)
                - time (required)
            - sunday_schedule (optional, block):
                - count (required)
                - time (required)
            - thursday_schedule (optional, block):
                - count (required)
                - time (required)
            - time_zone_name (optional)
            - tuesday_schedule (optional, block):
                - count (required)
                - time (required)
            - wednesday_schedule (optional, block):
                - count (required)
                - time (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    dev_center_project_id = string
    location              = string
    maximum_concurrency   = number
    name                  = string
    resource_group_name   = string
    tags                  = optional(map(string))
    work_folder           = optional(string)
    azure_devops_organization = object({
      organization = list(object({
        parallelism = number
        projects    = optional(list(string))
        url         = string
      }))
      permission = optional(object({
        administrator_account = optional(object({
          groups = optional(list(string))
          users  = optional(list(string))
        }))
        kind = string
      }))
    })
    virtual_machine_scale_set_fabric = object({
      image = list(object({
        aliases               = optional(list(string))
        buffer                = optional(string)
        id                    = optional(string)
        well_known_image_name = optional(string)
      }))
      os_disk_storage_account_type = optional(string)
      security = optional(object({
        interactive_logon_enabled = optional(bool)
        key_vault_management = optional(object({
          certificate_store_location = optional(string)
          certificate_store_name     = optional(string)
          key_export_enabled         = optional(bool)
          key_vault_certificate_ids  = list(string)
        }))
      }))
      sku_name = string
      storage = optional(object({
        caching              = optional(string)
        disk_size_in_gb      = number
        drive_letter         = optional(string)
        storage_account_type = optional(string)
      }))
      subnet_id = optional(string)
    })
    identity = optional(object({
      identity_ids = set(string)
      type         = string
    }))
    stateful_agent = optional(object({
      automatic_resource_prediction = optional(object({
        prediction_preference = optional(string)
      }))
      grace_period_time_span = optional(string)
      manual_resource_prediction = optional(object({
        all_week_schedule = optional(number)
        friday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        monday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        saturday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        sunday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        thursday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        time_zone_name = optional(string)
        tuesday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        wednesday_schedule = optional(list(object({
          count = number
          time  = string
        })))
      }))
      maximum_agent_lifetime = optional(string)
    }))
    stateless_agent = optional(object({
      automatic_resource_prediction = optional(object({
        prediction_preference = optional(string)
      }))
      manual_resource_prediction = optional(object({
        all_week_schedule = optional(number)
        friday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        monday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        saturday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        sunday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        thursday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        time_zone_name = optional(string)
        tuesday_schedule = optional(list(object({
          count = number
          time  = string
        })))
        wednesday_schedule = optional(list(object({
          count = number
          time  = string
        })))
      }))
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        length(v.azure_devops_organization.organization) >= 1
      )
    ])
    error_message = "Each organization list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        length(v.virtual_machine_scale_set_fabric.image) >= 1
      )
    ])
    error_message = "Each image list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        (can(regex("^[a-zA-Z0-9][a-zA-Z0-9-.]{1,42}[a-zA-Z0-9-]$", v.name)))
      )
    ])
    error_message = "all of: `name` can only include alphanumeric characters, periods (.) and hyphens (-). It must also start with alphanumeric characters and cannot end with periods (.) and length between 3 and 44."
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        alltrue([for item in v.azure_devops_organization.organization : ((can(regex("[a-zA-Z0-9]$", item.url))))])
      )
    ])
    error_message = "all of: url must end with a letter or number (1 further check(s) enforced by the provider, not mirrored here)"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        alltrue([for item in v.azure_devops_organization.organization : (item.parallelism >= 1 && item.parallelism <= 10000)])
      )
    ])
    error_message = "must be between 1 and 10000"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        alltrue([for item in v.azure_devops_organization.organization : (item.projects == null || (alltrue([for x in item.projects : (length(x) >= 1 && length(x) <= 64) && (can(regex("^[^_.]", x))) && (can(regex("[^.]$", x))) && (can(regex("^[^\\\\/:*?\"'<>;#$*{}+=\\[\\]|,\\x00-\\x1F\\x7F]*$", x)))])))])
      )
    ])
    error_message = "all of: must be between 1 and 64 characters; project name must not start with underscore or period; project name must not end with period; project name must not contain special characters: \\ / : * ? \" ' < > ; # $ * { } + = [ ] | , or control characters (1 further check(s) enforced by the provider, not mirrored here)"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.azure_devops_organization.permission == null || (contains(["CreatorOnly", "Inherit", "SpecificAccounts"], v.azure_devops_organization.permission.kind))
      )
    ])
    error_message = "must be one of: \"CreatorOnly\", \"Inherit\", \"SpecificAccounts\""
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.maximum_concurrency >= 1 && v.maximum_concurrency <= 10000
      )
    ])
    error_message = "must be between 1 and 10000"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        alltrue([for item in v.virtual_machine_scale_set_fabric.image : (item.aliases == null || (alltrue([for x in item.aliases : length(x) > 0])))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        alltrue([for item in v.virtual_machine_scale_set_fabric.image : (item.buffer == null || (can(regex("^(?:\\*|[0-9][0-9]?|100)$", item.buffer))))])
      )
    ])
    error_message = "Buffer must be \"*\" or value between 0 and 100."
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        alltrue([for item in v.virtual_machine_scale_set_fabric.image : (item.id == null || (can(regex("^(/[^/]+/[^/]+)+$", item.id))))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        alltrue([for item in v.virtual_machine_scale_set_fabric.image : (item.well_known_image_name == null || (length(item.well_known_image_name) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        length(v.virtual_machine_scale_set_fabric.sku_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.virtual_machine_scale_set_fabric.os_disk_storage_account_type == null || (contains(["Premium", "Standard", "StandardSSD"], v.virtual_machine_scale_set_fabric.os_disk_storage_account_type))
      )
    ])
    error_message = "must be one of: \"Premium\", \"Standard\", \"StandardSSD\""
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.virtual_machine_scale_set_fabric.subnet_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.virtual_machine_scale_set_fabric.subnet_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.virtual_machine_scale_set_fabric.security == null || (v.virtual_machine_scale_set_fabric.security.key_vault_management == null || (v.virtual_machine_scale_set_fabric.security.key_vault_management.certificate_store_location == null || (length(v.virtual_machine_scale_set_fabric.security.key_vault_management.certificate_store_location) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.virtual_machine_scale_set_fabric.security == null || (v.virtual_machine_scale_set_fabric.security.key_vault_management == null || (v.virtual_machine_scale_set_fabric.security.key_vault_management.certificate_store_name == null || (contains(["My", "Root"], v.virtual_machine_scale_set_fabric.security.key_vault_management.certificate_store_name))))
      )
    ])
    error_message = "must be one of: \"My\", \"Root\""
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.virtual_machine_scale_set_fabric.storage == null || (v.virtual_machine_scale_set_fabric.storage.caching == null || (contains(["ReadOnly", "ReadWrite"], v.virtual_machine_scale_set_fabric.storage.caching)))
      )
    ])
    error_message = "must be one of: \"ReadOnly\", \"ReadWrite\""
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.virtual_machine_scale_set_fabric.storage == null || (v.virtual_machine_scale_set_fabric.storage.disk_size_in_gb >= 1 && v.virtual_machine_scale_set_fabric.storage.disk_size_in_gb <= 32767)
      )
    ])
    error_message = "must be between 1 and 32767"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.virtual_machine_scale_set_fabric.storage == null || (v.virtual_machine_scale_set_fabric.storage.drive_letter == null || (can(regex("^[FGHIJKLMNOPQRSTUVWXYZfghijklmnopqrstuvwxyz]$", v.virtual_machine_scale_set_fabric.storage.drive_letter))))
      )
    ])
    error_message = "drive_letter must be a single letter and cannot be A, C, D, or E (case insensitive)"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.virtual_machine_scale_set_fabric.storage == null || (v.virtual_machine_scale_set_fabric.storage.storage_account_type == null || (contains(["Premium_LRS", "Premium_ZRS", "Standard_LRS", "StandardSSD_LRS", "StandardSSD_ZRS"], v.virtual_machine_scale_set_fabric.storage.storage_account_type)))
      )
    ])
    error_message = "must be one of: \"Premium_LRS\", \"Premium_ZRS\", \"Standard_LRS\", \"StandardSSD_LRS\", \"StandardSSD_ZRS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.identity == null || (contains(["UserAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.identity == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.all_week_schedule == null || (v.stateful_agent.manual_resource_prediction.all_week_schedule >= 1)))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.sunday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.sunday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.sunday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.sunday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.monday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.monday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.monday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.monday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.tuesday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.tuesday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.tuesday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.tuesday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.wednesday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.wednesday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.wednesday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.wednesday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.thursday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.thursday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.thursday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.thursday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.friday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.friday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.friday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.friday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.saturday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.saturday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.manual_resource_prediction == null || (v.stateful_agent.manual_resource_prediction.saturday_schedule == null || alltrue([for item in v.stateful_agent.manual_resource_prediction.saturday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateful_agent == null || (v.stateful_agent.automatic_resource_prediction == null || (v.stateful_agent.automatic_resource_prediction.prediction_preference == null || (contains(["Balanced", "BestPerformance", "MoreCostEffective", "MorePerformance", "MostCostEffective"], v.stateful_agent.automatic_resource_prediction.prediction_preference))))
      )
    ])
    error_message = "must be one of: \"Balanced\", \"BestPerformance\", \"MoreCostEffective\", \"MorePerformance\", \"MostCostEffective\""
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.all_week_schedule == null || (v.stateless_agent.manual_resource_prediction.all_week_schedule >= 1)))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.sunday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.sunday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.sunday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.sunday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.monday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.monday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.monday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.monday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.tuesday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.tuesday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.tuesday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.tuesday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.wednesday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.wednesday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.wednesday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.wednesday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.thursday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.thursday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.thursday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.thursday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.friday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.friday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.friday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.friday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.saturday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.saturday_schedule : (can(regex("^([01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", item.time)))])))
      )
    ])
    error_message = "must be a valid 24-hour time in format HH:MM:SS"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.manual_resource_prediction == null || (v.stateless_agent.manual_resource_prediction.saturday_schedule == null || alltrue([for item in v.stateless_agent.manual_resource_prediction.saturday_schedule : (item.count >= 0)])))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.stateless_agent == null || (v.stateless_agent.automatic_resource_prediction == null || (v.stateless_agent.automatic_resource_prediction.prediction_preference == null || (contains(["Balanced", "BestPerformance", "MoreCostEffective", "MorePerformance", "MostCostEffective"], v.stateless_agent.automatic_resource_prediction.prediction_preference))))
      )
    ])
    error_message = "must be one of: \"Balanced\", \"BestPerformance\", \"MoreCostEffective\", \"MorePerformance\", \"MostCostEffective\""
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.work_folder == null || (length(v.work_folder) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_devops_pools : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 23 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


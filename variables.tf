variable "vpc_config" {
  description = "The VPC configuration — required cidr_block and name for the VPC."
  type = object({
    cidr_block = string
    name       = string
  })

  validation {
    condition     = can(cidrnetmask(var.vpc_config.cidr_block))
    error_message = "The cidr_block config option must contain a valid CIDR block."
  }
}

variable "subnet_config" {
  description = <<-EOT
  A map of subnet configurations. Each entry must include:
    - cidr_block: the subnet CIDR (must be within the VPC CIDR).
    - az: availability zone (e.g. us-east-1a).
    - public: if true, an IGW and public route table are created. Defaults to false.
  EOT
  type = map(object({
    cidr_block = string
    public     = optional(bool, false)
    az         = string
  }))

  validation {
    condition = alltrue([
      for config in values(var.subnet_config) : can(cidrnetmask(config.cidr_block))
    ])
    error_message = "The cidr_block config option must contain a valid CIDR block."
  }
}
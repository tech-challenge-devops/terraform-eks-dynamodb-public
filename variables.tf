variable "table_name" {
  description = "Nome da tabela (é o valor de AWS_DYNAMODB_TABLE no analytics-service)"
  type        = string
  default     = "ToggleMasterAnalytics"
}

variable "hash_key" {
  description = "Partition key da tabela (o analytics-service grava event_id)"
  type        = string
  default     = "event_id"
}

variable "billing_mode" {
  description = "PAY_PER_REQUEST (sob demanda) ou PROVISIONED"
  type        = string
  default     = "PAY_PER_REQUEST"

  validation {
    condition     = contains(["PAY_PER_REQUEST", "PROVISIONED"], var.billing_mode)
    error_message = "Use PAY_PER_REQUEST ou PROVISIONED."
  }
}

variable "read_capacity" {
  description = "RCU (só com billing_mode = PROVISIONED)"
  type        = number
  default     = 1
}

variable "write_capacity" {
  description = "WCU (só com billing_mode = PROVISIONED)"
  type        = number
  default     = 1
}

variable "point_in_time_recovery" {
  description = "Habilita backup contínuo (PITR)"
  type        = bool
  default     = false
}

variable "deletion_protection" {
  description = "Bloqueia a exclusão da tabela"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags aplicadas a todos os recursos"
  type        = map(string)
  default     = {}
}

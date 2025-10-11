
variable "tenant_project_id" {
  description = "The project ID to deploy the resources to"
  type        = string
  default     = "tanent1"
}

variable "tenant_project_id_2" {
  description = "The project ID to deploy the resources to"
  type        = string
  default     = "tanent2"
}

variable "region" {
  description = "The region to deploy the resources to"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The zone to deploy the resources to"
  type        = string
  default     = "us-central1-a"
}
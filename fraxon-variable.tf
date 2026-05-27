variable "username" {
  description = "Fraxion integration username."
  type        = string
  sensitive   = true
}

variable "password" {
  description = "Fraxion integration password."
  type        = string
  sensitive   = true
}

variable "subscription_key" {
  description = "Fraxion API subscription key."
  type        = string
  sensitive   = true
}

variable "tenant_id" {
  description = "Fraxion tenant identifier."
  type        = string
  sensitive   = true
}

variable "client_secret" {
  description = "Fraxion OAuth client secret."
  type        = string
  sensitive   = true
}

variable "client_id" {
  description = "Fraxion OAuth client identifier."
  type        = string
  sensitive   = true
}

variable "cdd_access_token" {
  description = "CDD integration access token."
  type        = string
  sensitive   = true
}

variable "cdd_vault" {
  description = "CDD vault name."
  type        = string
}

variable "cdd_project" {
  description = "CDD project name."
  type        = string
}

variable "cdd_url" {
  description = "CDD API base URL."
  type        = string
}

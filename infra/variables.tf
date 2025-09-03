variable "location" {
  type    = string
  default = "eastasia"   # ✅ match existing resources
}

variable "resource_group" {
  type    = string
  default = "rg-sampleapi"
}

variable "app_service_plan" {
  type    = string
  default = "asp-sampleapi"
}

variable "webapp_name" {
  type    = string
  default = "web-sampleapi-12345" # must be globally unique
}

variable "newrelic_app_name" {
  type    = string
  default = "SampleApi-Prod"
}

variable "newrelic_license" {
  type      = string
  sensitive = true
  default   = "" # will be injected by pipeline secret
}


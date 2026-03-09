variable "region" {
  type = string
  default = "us-east-1"
}

variable "app_name" {
  type = string
  default = "openclaw"
}

variable "environment" {
  type = string
  default = "prod"
}

variable "nodejs_version" {
  type = string
  default = "22"
}

variable "go_version" {
  type = string
  default = "1.24.0"
}

variable "availability_zone" {
  type    = string
  default = "us-east-1a"
}

variable "blueprint_id" {
  type    = string
  default = "ubuntu_22_04"
}

variable "bundle_id" {
  type    = string
  default = "micro_3_0"
}

variable "region" {
  type = string
}

variable "app_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "nodejs_version" {
  type = string
}

variable "go_version" {
  type = string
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
  default = "nano_3_0"
}

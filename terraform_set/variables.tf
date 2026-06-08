variable "virtual_machines" {
 default = ""
}
variable "yc_token" {
  type      = string
  sensitive = true
  description = "OAuth token for Yandex Cloud authentication"
}

variable "cloud_id" {
  type = string
  description = "Yandex Cloud ID"
}

variable "folder_id" {
  type = string
  description = "Folder ID in Yandex Cloud"
}

provider "yandex" {
  zone      = var.zone
  token     = var.yc_token
  folder_id = var.folder_id
}

variable "yc_token" {
  type      = string
  sensitive = true
}
variable "folder_id" {
  type        = string
  description = "ID каталога Yandex Cloud"
}

variable "zone" {
  type        = string
  default     = "ru-central1-a"
}

variable "yc_access_key" {
  type        = string
  sensitive   = true
}

variable "yc_secret_key" {
  type        = string
  sensitive   = true
}

variable "ssh_public_key" {
  type        = string
  description = "Публичный SSH-ключ для доступа к VM"
}
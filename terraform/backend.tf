# terraform/backend.tf
terraform {
  # ✅ Локальный бэкенд 
  # (стейт будет в файле terraform.tfstate)

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.110"
    }
  }
}
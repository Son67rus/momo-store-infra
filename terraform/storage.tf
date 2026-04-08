resource "yandex_storage_bucket" "tf_state" {
  bucket = "tf-state-momo-store"
  folder_id = var.folder_id  
  acl    = "private"
}

resource "yandex_storage_bucket" "static_assets" {
  bucket = "momo-store-static-assets"
  folder_id = var.folder_id 
  acl    = "public-read"
  cors_rule {
    allowed_headers = ["*"]
    allowed_methods = ["GET"]
    allowed_origins = ["*"]
  }
}
output "k3s_public_ip" {
  value = yandex_compute_instance.k3s_node.network_interface[0].nat_ip_address
}

output "kubeconfig_command" {
  value = "scp ubuntu@${yandex_compute_instance.k3s_node.network_interface[0].nat_ip_address}:.kube/config ~/.kube/momo-store-config"
}

output "static_bucket_url" {
  value = "https://storage.yandexcloud.net/momo-store-static-assets/"
}
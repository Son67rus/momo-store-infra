resource "yandex_compute_instance" "k3s_node" {
  name        = "momo-store-k3s"
  platform_id = "standard-v2"
  zone        = var.zone

  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    initialize_params {
      image_id = "fd82j5pd6sr11kid8ehh" # Ubuntu 22.04 LTS 
      size     = 30
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.momo_subnet.id
    nat       = true
    security_group_ids = [yandex_vpc_security_group.k3s_sg.id]
  }

  metadata = {
    ssh-keys = "ubuntu:${var.ssh_public_key}"
    user-data = <<-EOT
      #cloud-config
      package_update: true
      packages:
        - curl
        - apt-transport-https
      runcmd:
        - curl -sfL https://get.k3s.io | sh -
        - systemctl enable k3s
        - chmod 644 /etc/rancher/k3s/k3s.yaml
        - mkdir -p /home/ubuntu/.kube
        - cp /etc/rancher/k3s/k3s.yaml /home/ubuntu/.kube/config
        - chown -R ubuntu:ubuntu /home/ubuntu/.kube
    EOT
  }

  scheduling_policy {
    preemptible = true # 
  }
}
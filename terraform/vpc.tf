resource "yandex_vpc_network" "momo_net" {
  name = "momo-store-network"
}

resource "yandex_vpc_subnet" "momo_subnet" {
  name           = "momo-store-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.momo_net.id
  v4_cidr_blocks = ["10.0.1.0/24"]
}

resource "yandex_vpc_security_group" "k3s_sg" {
  name       = "momo-store-k3s-sg"
  network_id = yandex_vpc_network.momo_net.id

  ingress {
    protocol       = "TCP"
    description    = "SSH"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 22
  }

  ingress {
    protocol       = "TCP"
    description    = "HTTP/HTTPS"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 80
  }

  ingress {
    protocol       = "TCP"
    description    = "K8s API"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 6443
  }

  egress {
    protocol       = "ANY"
    description    = "Allow all outbound"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}
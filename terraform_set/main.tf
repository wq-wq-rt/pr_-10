resource "yandex_vpc_network" "test-net" {
  name = "test-net"
}

resource "yandex_vpc_subnet" "test-net" {
  name         = "subnetwork-440342"
  zone         = "ru-central1-d"
  network_id   = yandex_vpc_network.test-net.id
  v4_cidr_blocks = ["192.168.1.0/24"]
}

resource "yandex_compute_disk" "boot-disk" {
  for_each = var.virtual_machines
  name     = each.value["disk_name"]
  type     = "network-hdd"
  zone     = "ru-central1-d"
  size     = each.value["disk"]
  image_id = each.value["template"]
}

resource "yandex_compute_instance" "virtual_machine" {
  for_each = var.virtual_machines

  name        = each.value["vm_name"]
  platform_id = "standard-v2"  # исправлено: v2 вместо v1
  zone        = "ru-central1-d"

  resources {
    cores         = each.value["vm_cpu"]
    memory        = each.value["ram"]
    core_fraction = 100
  }

  boot_disk {
    disk_id    = yandex_compute_disk.boot-disk[each.key].id
    auto_delete = true
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.test-net.id
    nat       = true
  }
  metadata = {
    ssh-keys = "fidanuka1:${file("~/.ssh/id_rsa.pub")}"
  } 
 
}


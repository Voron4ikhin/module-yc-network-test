terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"
  }

provider "yandex" {
  service_account_key_file = var.yandex_service_account_key_file
  cloud_id                 = var.yandex_cloud_id
  folder_id                = var.yandex_folder_id
  zone                     = var.yc_region
}

locals {
  vpc_name = "${var.env_name} ${var.vpc_name}"
  cluster_name = "${var.cluster_name}-${var.env_name}"
}

## Определение Yandex Cloud VPC
resource "yandex_vpc_network" "main" {
  name        = local.vpc_name
}

resource "yandex_vpc_subnet" "public-subnet-a" {
  name                  = "${local.vpc_name}-public-subnet-a"
  network_id            = yandex_vpc_network.main.id
  v4_cidr_blocks        = [var.public_subnet_a_cidr]
  zone                  = var.yc_zone_a
}

resource "yandex_vpc_subnet" "public-subnet-b" {
  name                  = "${local.vpc_name}-public-subnet-b"
  network_id            = yandex_vpc_network.main.id
  v4_cidr_blocks        = [var.public_subnet_b_cidr]
  zone                  = var.yc_zone_b
}

resource "yandex_vpc_subnet" "private-subnet-a" {
  name           = "${local.vpc_name}-private-subnet-a"
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [var.private_subnet_a_cidr]
  zone           = var.yc_zone_a
  route_table_id = yandex_vpc_route_table.private-route-a.id
}

resource "yandex_vpc_subnet" "private-subnet-b" {
  name           = "${local.vpc_name}-private-subnet-b"
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [var.private_subnet_b_cidr]
  zone           = var.yc_zone_b
  route_table_id = yandex_vpc_route_table.private-route-b.id
}

resource "yandex_vpc_gateway" "nat_gateway" {
  name = "${local.vpc_name}-nat-gateway"
  shared_egress_gateway {}
}

resource "yandex_vpc_route_table" "private-route-a" {
  name       = "${local.vpc_name}-private-route-a"
  network_id = yandex_vpc_network.main.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat_gateway.id
  }
}

resource "yandex_vpc_route_table" "private-route-b" {
  name       = "${local.vpc_name}-private-route-b"
  network_id = yandex_vpc_network.main.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat_gateway.id
  }
}

resource "yandex_dns_zone" "private_zone" {
  name        = "${local.cluster_name}-private-zone"
  description = "Private DNS zone for cluster"
  zone        = "${var.env_name}.${var.vpc_name}.local."
  public      = false
}

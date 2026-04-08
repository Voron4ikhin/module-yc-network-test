# Общие переменные
variable "env_name" {
  description = "Environment name (dev, staging, prod)"
  type        = string
}

variable "vpc_name" {
  description = "VPC name"
  type        = string
  default     = "vpc"
}

variable "cluster_name" {
  description = "Kubernetes cluster name"
  type        = string
  default     = "k8s"
}

variable "yandex_folder_id" {
  description = "Folder ID"
  type        = string
}

variable "yandex_cloud_id" {
  description = "Cloud ID"
  type        = string
}

variable "yandex_service_account_key_file" {
  description = "Route to key file"
  type        = string
}

# AWS регион заменяем на Yandex Cloud регион
variable "yc_region" {
  description = "Yandex Cloud region"
  type        = string
  default     = "ru-central1"
}

# Зоны доступности Yandex Cloud
variable "yc_zone_a" {
  description = "Yandex Cloud availability zone A"
  type        = string
  default     = "ru-central1-a"
}

variable "yc_zone_b" {
  description = "Yandex Cloud availability zone B"
  type        = string
  default     = "ru-central1-b"
}

# CIDR блоки VPC
variable "main_vpc_cidr" {
  description = "Main VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_a_cidr" {
  description = "Public subnet A CIDR block"
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet_b_cidr" {
  description = "Public subnet B CIDR block"
  type        = string
  default     = "10.0.2.0/24"
}

variable "private_subnet_a_cidr" {
  description = "Private subnet A CIDR block"
  type        = string
  default     = "10.0.3.0/24"
}

variable "private_subnet_b_cidr" {
  description = "Private subnet B CIDR block"
  type        = string
  default     = "10.0.4.0/24"
}
variable "prefix" {
  description = "Префікс для найменування ресурсів"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR блок для VPC"
  type        = string
  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "Необхідно вказати валідний IPv4 CIDR блок."
  }
}

variable "subnet_a_cidr" { type = string }
variable "subnet_b_cidr" { type = string }

variable "web_port" {
  description = "TCP порт для вебсервера"
  type        = number
  validation {
    condition     = var.web_port >= 1024 && var.web_port <= 65535
    error_message = "Порт повинен бути у діапазоні 1024-65535."
  }
}

variable "apache_server_name" { type = string }
variable "apache_doc_root"    { type = string }

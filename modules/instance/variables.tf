variable "public_key_path" {
  description = "Ruta al archivo de la clave pública SSH"
  default     = "~/.ssh/id_rsa.pub"
}

variable "my_ip" {
  description = "IP pública (sin /32)"
  default     = "181.23.119.26"
}

variable "vpc_id" {
  description = "The ID of the VPC to launch the instance in."
  type        = string
}

variable "public_subnet_id" {
  description = "The ID of the public subnet to launch the instance in."
  type        = string
}

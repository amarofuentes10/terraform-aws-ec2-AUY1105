variable "ami_id" {
  description = "ID de la AMI (Amazon Machine Image) a utilizar para la instancia"
  type        = string
}

variable "instance_type" {
  description = "Tipo de instancia EC2 (ej. t2.micro)"
  type        = string
  default     = "t2.micro"
}

variable "subnet_id" {
  description = "ID de la subred donde se desplegara la instancia"
  type        = string
}

variable "security_group_ids" {
  description = "Lista de IDs de Security Groups a asociar a la instancia"
  type        = list(string)
}

variable "instance_name" {
  description = "Nombre que se asignara a la instancia EC2 en los tags"
  type        = string
}
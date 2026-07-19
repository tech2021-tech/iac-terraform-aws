variable "region" {
  description = "Région AWS"
  type        = string
  default     = "eu-west-1"
}

variable "project" {
  description = "Nom du projet (préfixe des ressources)"
  type        = string
  default     = "demo-app"
}

variable "ami_id" {
  description = "AMI de base (ex. Ubuntu 22.04)"
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
  default     = "t3.micro"
}

variable "admin_cidr" {
  description = "CIDR autorisé pour SSH"
  type        = string
  default     = "203.0.113.0/24"
}

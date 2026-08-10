variable "aws_region" {
  description = "Regiao AWS onde os recursos serao criados"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR da VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "Tipo da instancia EC2 (mantenha t2.micro para caber no Free Tier)"
  type        = string
  default     = "t2.micro"
}

variable "meu_ip_cidr" {
  description = "CIDR do seu IP publico, no formato IP/32, autorizado a acessar a porta 22. Descubra com: curl -s https://checkip.amazonaws.com"
  type        = string
}

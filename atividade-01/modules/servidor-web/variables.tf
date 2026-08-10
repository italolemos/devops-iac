variable "nome_projeto" {
  description = "Nome usado como prefixo para identificar os recursos deste modulo."
  type        = string
}

variable "instance_type" {
  description = "Tipo da instancia EC2 (mantenha t2.micro ou t3.micro para caber no Free Tier)."
  type        = string
  default     = "t2.micro"
}

variable "porta_liberada" {
  description = "Porta TCP liberada no Security Group alem da porta 22 (SSH)."
  type        = number
  default     = 80
}

variable "meu_ip_cidr" {
  description = "CIDR (formato IP/32) autorizado a acessar a porta 22. Descubra com: curl -s https://checkip.amazonaws.com"
  type        = string
}

variable "ssh_port" {
  description = "Porta SSH."
  type        = number
  default     = 22
}


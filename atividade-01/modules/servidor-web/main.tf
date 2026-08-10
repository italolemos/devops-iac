data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_security_group" "web" {
  name        = "secgrp-${var.nome_projeto}"
  description = "Libera SSH restrito e a porta de aplicacao do modulo servidor-web"

  ingress {
    description = "SSH apenas do IP autorizado"
    from_port   = var.ssh_port
    to_port     = var.ssh_port
    protocol    = "tcp"
    cidr_blocks = [var.meu_ip_cidr]
  }

  ingress {
    description = "Porta de aplicacao"
    from_port   = var.porta_liberada
    to_port     = var.porta_liberada
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name  = "security-grp-${var.nome_projeto}"
    Curso = "pos-devops-iac"
    Ambiente  = terraform.workspace
  }
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux_2023.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web.id]

  user_data = <<-EOF
      #!/bin/bash
      dnf install -y httpd
      systemctl enable httpd
      systemctl start httpd
      cat <<HTML > /var/www/html/index.html
      <html>
        <body>
          <h1>Atividade 1 - Terraform</h1>
          <p>Aluno: Italo Lemos</p>
          <p>Turma: Pos-devops - 2025.2</p>
        </body>
      </html>
      HTML
  EOF

  tags = {
    Name  = "instancia-ec2-${var.nome_projeto}-${terraform.workspace}"
    Curso = "pos-devops-iac"
    Ambiente = terraform.workspace
  }
}

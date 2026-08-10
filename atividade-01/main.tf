# provider
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "pos-devops-iac-terraform-state-atividade-01"
    key          = "terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

# provider region
provider "aws" {
  region = var.aws_region
}

resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr

  tags = {
    Name     = "vpc-${terraform.workspace}"
    Curso    = "pos-devops-iac"
    Ambiente = terraform.workspace
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name     = "igw-${terraform.workspace}"
    Curso    = "pos-devops-iac"
    Ambiente = terraform.workspace
  }
}

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name     = "public-subnet-${terraform.workspace}"
    Curso    = "pos-devops-iac"
    Ambiente = terraform.workspace
  }
}

resource "aws_route_table" "route_table" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name     = "public-rt-${terraform.workspace}"
    Curso    = "pos-devops-iac"
    Ambiente = terraform.workspace
  }
}

locals {
  tipo_instancia_por_ambiente = {
    dev  = "t2.micro"
    prod = "t3.micro"
  }

  tipo_instancia = lookup(local.tipo_instancia_por_ambiente, terraform.workspace, "t2.micro")
}

module "servidor_web" {
  source = "./modules/servidor-web"

  nome_projeto   = "pos-devops-iac-modulos"
  instance_type  = local.tipo_instancia
  porta_liberada = 80
  meu_ip_cidr    = var.meu_ip_cidr
}
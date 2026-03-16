module "vpc" {

  source = "./modules/vpc"

  vpc_cidr             = var.vpc_cidr
  public_subnet_cidr   = var.public_subnet_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr
  private_subnet_cidr  = var.private_subnet_cidr

}

module "security" {

  source = "./modules/security"

  vpc_id = module.vpc.vpc_id

}

module "ec2" {

  source = "./modules/ec2"

  subnet_id = module.vpc.public_subnet_id
  sg_id     = module.security.ec2_sg

}

module "alb" {

  source = "./modules/alb"

  vpc_id       = module.vpc.vpc_id
  subnet1      = module.vpc.public_subnet_id
  subnet2      = module.vpc.public_subnet2_id
  alb_sg       = module.security.alb_sg
  instance_ids = module.ec2.instance_ids

}
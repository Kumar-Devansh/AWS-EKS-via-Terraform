module "eks" {
  source = "terraform-aws-modules/eks/aws" 
   version = "~> 21.0"

  name               = local.name
  kubernetes_version = "1.33"

  cluster_endpoint_public_access = true

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets  

  

  tags = {
    Environment = local.env
    Terraform   = "true"
  }
  # Till here is the only control plane configuration, rest is worker node configuration.
}
module "vpc" {                                                         # module is used to call reusable terraform code
  source = "terraform-aws-modules/vpc/aws"                             # calling vpc module from terraform registry

  name = "my-vpc"                                                      # vpc name
  cidr = "10.0.0.0/16"                                                 # vpc cidr block

  azs             = ["eu-west-1a", "eu-west-1b", "eu-west-1c"]         # availability zones
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]       # private subnets
  public_subnets  = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"] # public subnets

  enable_nat_gateway = true                                             # enable nat gateway for private subnets
  enable_vpn_gateway = true                                             # enable vpn gateway

  tags = {
    Terraform = "true"
    Environment = "var.environment"
  }
}
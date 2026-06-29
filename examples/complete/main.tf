# Public subnets are indicated by setting public = true.
# This triggers creation of an IGW, a public route table,
# and route table associations for those subnets.
# Omitting public (or setting it to false) makes the subnet private.

module "vpc" {
  source = "../../"

  vpc_config = {
    cidr_block = "10.0.0.0/16"
    name       = "example-vpc"
  }

  subnet_config = {
    public_subnet = {
      cidr_block = "10.0.0.0/24"
      az         = "us-east-1a"
      public     = true
    }
    private_subnet = {
      cidr_block = "10.0.128.0/24"
      az         = "us-east-1b"
    }
  }
}
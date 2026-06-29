# Networking Module

This module manages the creation of VPCs and subnets, supporting both public and private subnet types.

## Example Usage

```hcl
module "vpc" {
  source = "./modules/networking"

  vpc_config = {
    cidr_block = "10.0.0.0/16"
    name       = "my-vpc"
  }

  subnet_config = {
    public_subnet = {
      cidr_block = "10.0.0.0/24"
      az         = "us-east-1a"
      public     = true
    }
  }
}
```
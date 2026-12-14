provider "aws" {
  region = var.region
}

# Lecture en lecture seule des outputs du composant network depuis son état S3
data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "network/terraform.tfstate"
    region = var.region
  }
}

# Appel du module local réutilisable application
module "application" {
  source = "../../../modules/application"

  project       = var.project
  env           = var.env
  vpc_id        = data.terraform_remote_state.network.outputs.vpc_id
  subnet_id     = data.terraform_remote_state.network.outputs.public_subnets[0]
  instance_type = var.instance_type
}
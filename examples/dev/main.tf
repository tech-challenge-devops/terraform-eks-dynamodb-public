provider "aws" {
  region = "us-east-1"
}

module "dynamodb" {
  source = "../.."

  table_name = "togglemaster-dev-analytics"

  tags = {
    Project     = "togglemaster"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}

output "table_name" {
  value = module.dynamodb.table_name
}

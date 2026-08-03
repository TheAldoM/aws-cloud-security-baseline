locals {
  common_tags = {
    project     = var.project
    environment = var.environment
  }
  prefix = "${var.project}-${var.environment}"
}
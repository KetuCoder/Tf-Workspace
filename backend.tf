terraform {
  backend "s3" {
      bucket = "my-statefile-states"
      key = "workspace-demo/terraform.tfstate"
      region = "us-east-1"
      dynamodb_table = "tf-locks"
      encrypt = true
    }
}
resource "aws_dynamodb_table" "example" {
  name             = "${var.env}-app-table"
  hash_key         = "${var.hash-key}-hash-key"
  billing_mode     = "PAY_PER_REQUEST"

  attribute {
    name = "${var.hash-key}-hash-key"
    type = "S"
  }
  tags = {
        Name = "${var.env}-app-table"
    }
}



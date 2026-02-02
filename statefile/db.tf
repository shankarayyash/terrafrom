resource "aws_dynamodb_table" "basic-dynamodb-table" {
  name           = "my-unique-terraform-state-table"
  billing_mode   = "pay_per_request"
  hash_key       = "UserId"
  
  attribute {
    name = "UserId"
    type = "S"
  }
  tags = {
    Name        = "my-unique-terraform-state-table"
   
  }
}
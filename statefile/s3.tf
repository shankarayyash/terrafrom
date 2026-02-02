resource "aws_s3_bucket" "remote_s3bucket" {
    bucket = "my-unique-terraform-state-bucket-123456"  # replace with a unique bucket name
   
   tags = {
        Name        = "my-unique-terraform-state-bucket-123456"
        
   }
   }

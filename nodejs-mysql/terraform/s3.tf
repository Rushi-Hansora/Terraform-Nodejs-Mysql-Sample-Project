resource "aws_s3_bucket" "rushi-demo-bucket" {
  bucket = "rushi-demo-bucket-123"

tags={
    Name = "Rushi Demo Bucket"
    Environment = "Dev"
  }
  
}

resource "aws_s3_object" "rushi-demo-object" {
  bucket = aws_s3_bucket.rushi-demo-bucket.bucket
  for_each=fileset("../public/images","**")
  key = "images/${each.key}"
  source = "../public/images/${each.key}"
  }
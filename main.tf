module "prd" {
  source         = "./infra-app"
  env            = "prd"
  instance_count = 1
  bucket-name    = "app-bucket"
  hash-key       = "prd-app"
  ami_id         = "ami-02d26659fd82cf299"
  instance_type  = "t3.micro"
  volume_size    = 10

}
module "dev" {
  source         = "./infra-app"
  env            = "dev"
  instance_count = 1
  bucket-name    = "app-bucket"
  hash-key       = "dev-app"
  ami_id         = "ami-02d26659fd82cf299"
  instance_type  = "t3.micro"
  volume_size    = 15

}
module "stg" {
  source         = "./infra-app"
  env            = "stg"
  instance_count = 1
  bucket-name    = "app-bucket"
  hash-key       = "stg-app"
  ami_id         = "ami-02d26659fd82cf299"
  instance_type  = "t3.micro"
  volume_size    = 8

}
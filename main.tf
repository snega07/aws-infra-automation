module "name" {
 source = "./modules/networking"
 tag = {
   Name        = "caresync"
   Environment = "dev"
 }
 vpc_cidr = "10.1.0.0/16"
 public_subnet_cidrs = ["10.1.1.0/24"]
 private_subnet_cidrs = ["10.1.2.0/24"]
 ec2_key_name="caresync"
}
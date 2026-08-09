module "instances" {
  source = "./modules/Instance"
  ami_id = data.aws_ami.ubuntu.id
}
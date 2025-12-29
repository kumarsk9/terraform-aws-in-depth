variable "subnet_id" {
  type = string
  description = "The Subnet to launch this resource in."
}

module "my_instance" {
  source = "https://github.com/kumarsk9/terraform-aws-in-depth//modules/ec2_instance"
  subnet_id     = var.subnet_id
  instance_type = "t3.large"
}

output "instance_arn" {
  value = module.my_instance.aws_instance_arn
}
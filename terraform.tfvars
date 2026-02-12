region              = "us-east-2"
vpc_cidr            = "10.80.0.0/16"
vpc_name            = "Polaris"
Public_subnet_cidr  = ["10.80.1.0/24", "10.80.2.0/24", "10.80.3.0/24"]
Private_subnet_cidr = ["10.80.10.0/24", "10.80.20.0/24", "10.80.30.0/24"]
az                  = ["us-east-2a", "us-east-2b", "us-east-2c"]
ami = {
  us-east-2  = "ami-06e3c045d79fd65d9"
  us-east-1  = "ami-0b6c6ebed2801a5cb"
  ap-south-1 = "ami-019715e0d74f695be"
}
key = {
  us-east-2  = "Desktp_key"
  us-east-1  = "Desktop_key"
  ap-south-1 = "Desktop_key"
}
type = "t2.micro"
env  = "Dev"



resource "aws_instance" "vm-dev1" {
  ami           = "ami-07b4cf80e7d0a1829"
  instance_type = "t3.micro"

  tags = {
    Name = "vm-dev1"
  }
}


resource "aws_ebs_volume" "ebs-exten" {
    availability_zone = "ap-northeast-1a"
    size = 10
  
}


resource "aws_instance" "vm-dev1" {
  ami           = "ami-07b4cf80e7d0a1829"
  instance_type = "t3.micro"

  tags = {
    Name = "vm-dev1"
  }
}


resource "aws_ebs_volume" "ebs-exten" {
    availability_zone = aws_instance.vm-dev1.availability_zone
    size = 10
  
}

resource "aws_volume_attachment" "ebs-attach" {
  device_name = "/dev/sdh"
  volume_id = aws_ebs_volume.ebs-exten.id
  instance_id = aws_instance.vm-dev1.id
  
}
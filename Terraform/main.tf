resource "aws_security_group" "hospital_sg" {
  name = "hospital-management-sg"

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = [ "your public ip/32" ]
  }

 ingress {
    from_port = 8080
    to_port = 8080
    protocol = "tcp"
    cidr_blocks = [ "your public ip/32" ]
  } 

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}

resource "aws_instance" "hospital_server" {
  ami = var.ami_id
  instance_type = var.instance-type
  key_name = var.key_name
  vpc_security_group_ids = [aws_security_group.hospital_sg.id]

  tags = {
    name = "Hospital-Management-Server"
  }
}
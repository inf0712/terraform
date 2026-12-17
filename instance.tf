resource "aws_instance" "servers"{
	ami = "ami-0b536f690ea18620e"
	instance_type = "t3.micro"
	count =3
	vpc_security_group_ids= [aws_security_group.protect.id]


	tags = {
		Name = "test-instance"
		env = "TESTING"
	}
}

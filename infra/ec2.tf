resource "aws_instance" "web"{
    ami = "ami-0b09ffb6d8b58ca91"
    instance_type = "t2.micro"
    subnet_id = aws_subnet.public.id
    vpc_security_group_ids = [aws_security_group.ec2_sg.id]
    associate_public_ip_address = true

    tags = {
        Name = "EC2-web"
    }
    key_name = "my_keypair"

    depends_on = [aws_security_group.ec2_sg]
}

resource "aws_db_subnet_group" "mydb_subnet" {
    name = "mydb-subnet"
    subnet_ids = [aws_subnet.private1.id, aws_subnet.private2.id]
}
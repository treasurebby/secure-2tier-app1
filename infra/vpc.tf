resource "aws_vpc" "my_vpc"{
    cidr_block    ="10.0.0.0/16"
    enable_dns_support = true
    enable_dns_hostnames = true

    tags = {
        name = "my-main-vpc"
    }
}

resource "aws_subnet" "public"{
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = "10.0.1.0/24"
    map_public_ip_on_launch  = true

    tags = {
        name = "public-subnet-ec2"
    }
}
resource "aws_subnet" "private1"{
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = "10.0.4.0/24"
    availability_zone = "us-east-1a"
    map_public_ip_on_launch = false
    
    tags = {
        name = "private-subnet-rds-1"
    }
}
resource "aws_subnet" "private2"{
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = "10.0.3.0/24" 
    availability_zone = "us-east-1b"
    map_public_ip_on_launch = false
    
    tags = {
        name = "private-subnet-rds-2"
    }
}



resource "aws_internet_gateway" "my_igw"{
    vpc_id = aws_vpc.my_vpc.id

    tags = {
        name = "my_igw"
    }
}

resource "aws_route_table" "public_rt"{
    vpc_id = aws_vpc.my_vpc.id

    route{
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my_igw.id
    }

    tags = {
        name = "public_rt"
    }

}
resource "aws_route_table_association" "public_association"{
    subnet_id = aws_subnet.public.id
    route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table" "private_rt"{
    vpc_id = aws_vpc.my_vpc.id

    tags = {
        name = "private_rt"
    }

}
resource "aws_route_table_association" "private_association"{
    subnet_id = aws_subnet.private1.id
    route_table_id = aws_route_table.private_rt.id
}



resource "aws_security_group" "ec2_sg"{
    name = "ec2_sg"
    description = "Allow HTTP, HTTPS, SSH"
    vpc_id = aws_vpc.my_vpc.id

    ingress {
        description = "HTTP"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
    description = "HTTPs"
    from_port = 443
    to_port = 443
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
    description = "SSH"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["105.113.103.22/32"]
    }

    ingress {
    description = "SSH"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["102.88.109.136/32"]
    }

    egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }    
}

resource "aws_security_group" "rds_sg"{
    name = "rds_sg"
    description = "Allow DB access from EC2"
    vpc_id = aws_vpc.my_vpc.id

    ingress {
        description = "ec2 access"
        from_port = 3306
        to_port = 3306
        protocol = "tcp"
        
        security_groups = [aws_security_group.ec2_sg.id]
    }
    ingress {
    description = "My laptop access"
    from_port = 3306
    to_port = 3306
    protocol = "tcp"
        
    cidr_blocks = ["105.113.103.22/32"]
    }

    ingress {
    description = "My laptop access"
    from_port = 3306
    to_port = 3306
    protocol = "tcp"
        
    cidr_blocks = ["102.88.109.136/32"]
    }


    

    egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    } 
}

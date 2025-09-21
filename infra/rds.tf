resource "aws_db_instance" "my_db"{
    allocated_storage = 20
    engine = "mysql"
    engine_version = "8.0"
    instance_class = "db.t3.micro"
    db_name = "myappdb"
    username = "admin"
    password = "password123"
    parameter_group_name = "default.mysql8.0"
    skip_final_snapshot = true
    multi_az = false

    vpc_security_group_ids = [aws_security_group.rds_sg.id]
    db_subnet_group_name = aws_db_subnet_group.mydb_subnet.name
}
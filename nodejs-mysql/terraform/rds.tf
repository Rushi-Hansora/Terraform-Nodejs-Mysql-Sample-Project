resource "aws_db_instance" "rushi-db-instance" {
  allocated_storage      = 10
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  db_name                = "rushidemodb"
  username               = "admin"
  password               = "Rushi12345"
  parameter_group_name   = "default.mysql8.0"
  skip_final_snapshot    = true
  identifier             = "nodejs-mysql-db-instance"
  publicly_accessible    = true
  vpc_security_group_ids = [aws_security_group.rushi-security-group-db.id]

}

resource "aws_security_group" "rushi-security-group-db" {
  name        = "rushi-security-group-db"
  description = "Security group for Rushi Demo RDS Instance"
  vpc_id      = "vpc-0be2b3452cd99c649"

  ingress {
    description     = "Allow MySQL"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    cidr_blocks     = ["49.34.162.132/32"]
    security_groups = [aws_security_group.rushi-security-group.id]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }


}

locals {
  db_endpoint=element(split(":",aws_db_instance.rushi-db-instance.endpoint),0)
}

output "db_endpoint" {
  value = local.db_endpoint
}

output "db_username" {
  value = aws_db_instance.rushi-db-instance.username
}
output "db_name" {
  value = aws_db_instance.rushi-db-instance.db_name
}
    

resource "aws_instance" "rushi-demo-instance" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  vpc_security_group_ids      = [aws_security_group.rushi-security-group.id]
  key_name                    = "rushi-key-pair"
  associate_public_ip_address = true
  depends_on=[aws_s3_object.rushi-demo-object]
  user_data=<<-EOF
              #!/bin/bash
              yum install -y git nodejs npm
              git clone https://github.com/verma-kunal/nodejs-mysql.git /home/ec2-user/nodejs-mysql
              cd /home/ec2-user/nodejs-mysql
              sudo yum update -y
              sudo yum install nodejs npm -y

              echo "DB_HOST=${local.db_endpoint}" | sudo tee .env
              echo "DB_USER=${aws_db_instance.rushi-db-instance.username}" | sudo tee -a .env
              echo "DB_PASS=${aws_db_instance.rushi-db-instance.password}" | sudo tee -a .env
              echo "DB_NAME=${aws_db_instance.rushi-db-instance.db_name}" | sudo tee -a .env
              echo "PORT=3000" | sudo tee -a .env
              echo "TABLE_NAME=users" | sudo tee -a .env
                npm install


            EOF
            user_data_replace_on_change = true


  tags = {
    Name =var.app_name

  }

}

resource "aws_security_group" "rushi-security-group" {
    name        = "rushi-security-group"
    description = "Security group for Rushi Demo EC2 Instance"
    vpc_id      = var.vpc_id

    ingress {
        description = "Allow SSH"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
  
}
    ingress{
        description="TLS from vpc"
        from_port=443
        to_port=443
        protocol="tcp"
        cidr_blocks=["0.0.0.0/0"]
    }

    ingress{
        description="TCP"
        from_port=3000
        to_port=3000
        protocol="tcp"
        cidr_blocks=["0.0.0.0/0"]
    }

    egress {
        description = "Allow all outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]


}

}

# module "rushi-security-group" {
#     source = "terraform-aws-modules/security-group/aws"
#     version= "5.2.0"
#      name        = "rushi-security-group"
#      description = "Security group for Rushi Demo EC2 Instance"
#      vpc_id      = var.vpc_id

#     ingress_rules=["https-443-tcp","ssh-tcp"]
#     ingress_with_cidr_blocks=[
#     {
#     from_port=3000,
#     to_port=3000,
#     protocol="tcp",
#     cidr_blocks="0.0.0.0/0",
#     }
#     ]

#     egress_rules=["all-all"]
  
# }

output "ec2_public_ip" {
    value = "ssh -i C:\\Downloads\\rushi-key-pair.pem ec2-user@${aws_instance.rushi-demo-instance.public_ip}"
  
}
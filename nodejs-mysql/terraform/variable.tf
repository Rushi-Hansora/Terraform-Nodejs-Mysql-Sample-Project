variable "ami_id" {
    description = "The AMI ID for the EC2 instance"
    default     = "ami-0685bcc683dadb6b9"
    type        = string

  
}

variable "instance_type" {
    description = "The instance type for the EC2 instance"
    default     = "t3.micro"
    type        = string
  
}

variable "app_name" {
    default="Rushi Demo EC2 Instance"
  
}

variable "vpc_id" {
    description = "The VPC ID for the security group"
    default     = "vpc-0be2b3452cd99c649"
    type        = string



  
}
variable "ec2_instance_type" {                                     # variable block to define instance type
  description = "Type of EC2 instance to launch"
  type        = string                                             # type of variable
  default     = "t2.micro"                                         # default value
}

variable "ec2_ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-0c5204531f799e0c6"
}

variable "ec2_root_storage_size" {
    description = "Root storage size for the EC2 instance in GB"
    type        = number
    default     = 8
}

variable "ec2_key_name" {
  description = "Name of the key pair to use for SSH access"
  type        = string
  default     = "my-key-pair"
}
variable "environment" {
  description = "Environment tag for resources"
  type        = string
  default     = "production"
}
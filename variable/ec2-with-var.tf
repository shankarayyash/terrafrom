# key pair    ( login to instances )

resource "aws_key_pair" "key_pair" {             # resource type and name
  key_name   = "my-key-pair"                     # key pair name
  public_key = file("~/.ssh/id_rsa.pub")          # public key location or path   or  direct value can shared here
}
    
# vpc and security group should be created first before launching ec2 instance

resource aws_default_vpc default{
  
}

resource "aws_security_group" "allow_ssh" {                   # resource type and name
    name        = "automated-security-group"                  # security group name
    description = "Security group for allowing SSH access"    # description
    vpc_id      = aws_default_vpc.default.id                # interpolating vpc id
    
    tags ={
      Name = "automated-security-group"
    }


# inbound rule         #inbound means incoming traffic to ec2 instance
    ingress {
      from_port   = 22                                      # port range start
      to_port     = 22                                      # port range end
      protocol    = "tcp"                                   # protocol type
      cidr_blocks = ["0.0.0.0/0"]                           # source ip range
      description = "Allow SSH access from anywhere"        # description

    } 

# outbound rule        # outbound means outgoing traffic from ec2 instance
    egress {
      from_port   = 80                                      # port range start
      to_port     = 80                                      # port range end
      protocol    = "tcp"                                   # protocol type
      cidr_blocks = ["0.0.0.0/0"]                           # destination ip range
      description = "Allow all outbound traffic"            # description
    }

    ingress {
      from_port   = 8000                                      # port range start
        to_port     = 8000                                      # port range end
        protocol    = "tcp"                                   # protocol 
        cidr_blocks = ["0.0.0.0/0"]                           # source ip range
        description = "Allow HTTP access from anywhere"        # description
    }
     egress {
      from_port   = 8000                                      # port range start
        to_port     = 8000                                      # port range end
        protocol    = "-1"                                   # protocol -1 means all protocols
        cidr_blocks = ["0.0.0.0/0"]                           # destination ip range
        description = "Allow all outbound traffic"            # description
    }
} 


 # ec2 instance
 resource "aws_instance" "my_ec2_instance" {                           # resource type and name
   key_name               = aws_key_pair.key_pair.key_name             # interpolating key pair name
   security_groups      = [aws_security_group.allow_ssh.name]           # interpolating security group name
   instance_type        = var.ec2_instance_type                         # instance type
   ami                  = var.ec2_ami_id                                # ami id for us-west-2 region for amazon linux 2

   root_block_device {                                                   # root block device configuration
     volume_size = var.ec2_root_storage_size                                  # volume size in GB
     volume_type = "gp2"                                                    # volume type
     delete_on_termination = true                                             # delete volume on instance termination

     tags = {
       Name = "my-root-volume"
        environment = "production"
        }
    }
 }
   
 
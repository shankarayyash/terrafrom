# key pair    ( login to instances )

resource "aws_key_pair" "key_pair" {                 # resource type and name
  key_name   = "my-key-pair"                         # key pair name
  public_key = file("~/.ssh/id_rsa.pub")          # public key location or path   or  direct value can shared here
}
    
# vpc and security group should be created first before launching ec2 instance

resource aws_default_vpc default{
  
}

resource "aws_security_group" "allow_ssh" {                   # resource type and name
    name        = "automated-security-group"                  # security group name
    description = "Security group for allowing SSH access"    # description
    vpc_id      = aws_default_vpc.default.id                  # interpolating vpc id
    
    tags ={
      Name = "automated-security-group"
    }


# inbound rule                                                 #inbound means incoming traffic to ec2 instance
    ingress {
      from_port   = 22                                      # port range start
      to_port     = 22                                      # port range end
      protocol    = "tcp"                                   # protocol type
      cidr_blocks = ["0.0.0.0/0"]                           # source ip range
      description = "Allow SSH access from anywhere"        # description

    } 

# outbound rule                                             # outbound means outgoing traffic from ec2 instance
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
        to_port     = 8000                                    # port range end
        protocol    = "-1"                                    # protocol -1 means all protocols
        cidr_blocks = ["0.0.0.0/0"]                           # destination ip range
        description = "Allow all outbound traffic"            # description
    }
} 
# ec2 instance                                                  
 resource "aws_instance" "my_ec2_instance01" { 
   // count = 2                                                      #  2) way number of instances to launch  
# mata arguments                                                     #    # 3) way to create multiple instances using for_each
 for_each = {                                                         # define a map with instance names as keys and instance types as values
     instance1 = "t2.micro"                                           # instance name and type
     instance2 = "t2.medium"
   } 
   depends_on = [ aws_security_group.allow_ssh, aws_key_pair.key_pair ]           # ensure security group and key pair are created first
   key_name               = aws_key_pair.key_pair.key_name            
   security_groups      = [aws_security_group.allow_ssh.name]         
   instance_type        = each.value                                   # instance type from the map
   ami                  = var.ec2_ami_id                                
   root_block_device {                                                
     volume_size = var.ec2_root_storage_size                                   # volume size in GB
     volume_type = "gp2"                                                  
     delete_on_termination = true                                            
     tags = {
       Name = each.key                                               # instance name from the map
        }
    }
 }

 #  1) one way to create multiple instances is to copy paste the resource block and change the name

// resource "aws_instance" "my_ec2_instance02" {                          
  // key_name               = aws_key_pair.key_pair.key_name            
   //security_groups      = [aws_security_group.allow_ssh.name]         
  // instance_type        = var.ec2_instance_type                        
   //ami                  = var.ec2_ami_id                                
   //root_block_device {                                                
     //volume_size = var.ec2_root_storage_size                                
     //volume_type = "gp2"                                                  
     //delete_on_termination = true                                            
     //tags = {
      // Name = "my-root-volume"
        //}
    //}
 //}
 //
 
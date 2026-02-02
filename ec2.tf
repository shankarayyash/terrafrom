# key pair    ( login to instances )

resource "aws_key_pair" "key_pair" {             # resource type and name
  key_name   = "my-key-pair"                     # key pair name
  public_key = file("~/.ssh/id_rsa.pub")          # public key location or path   or  direct value can shared here
}
     # ssh-keygen     # to create key pair in command line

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
 resource "aws_instance" "my_ec2_instance" {         # resource type and name
   key_name               = aws_key_pair.key_pair.key_name        # interpolating key pair name
   security_groups      = [aws_security_group.allow_ssh.name]  # interpolating security group name
   instance_type        = "t2.micro"                      # instance type
   ami                  = "ami-0c5204531f799e0c6"        # ami id for us-west-2 region for amazon linux 2
    user_data            = file("shellsripts.sh/installnginx.sh")   # user data script to install nginx
   root_block_device {                             # root block device configuration
     volume_size = 8                                # volume size in GB
     volume_type = "gp2"                           # volume type
     delete_on_termination = true                   # delete volume on instance termination

     tags = {
       Name = "my-root-volume"
       environment = "production"
        }
    }
 }
   
   # add permissions in aws account 
     # administratoraccess

    # chmod 400 my-key-pair        # to set permissions for the private key file
    # ssh -i my-key-pair <copy ssh client and paste the command>    #command to connect ec2 instance
      



   # Terraform Commands:

   # terraform init        # to initialize the configuration
      # example: terraform init -backend-config="bucket=my-terraform-state-bucket" -backend-config="region=us-west-2"
      #
   # terraform plan        # to see the execution plan
      # example: terraform plan -out=tfplan
   # terraform apply       # to apply the configuration and create resources
       # example: terraform apply "tfplan"
   # terraform destroy     # to destroy the created resources
      # example: terraform destroy -auto-approve
      # terraform destroy -target=aws_instance.my_ec2_instance   # to destroy specific resource
      # terraform fmt         # to format the code
      # terraform validate    # to validate the code
      # terraform show        # to see the details of created resources 
      # terraform state list  # to list all resources in the state file
      # terraform state show <resource_name>   # to see details of a specific resource in the state file
      # terraform output      # to see the output values
      # terraform version     # to see the terraform version
      # terraform validate    # to validate the configuration files
      # terraform refresh     # to update the state file with real resources
      # terraform import <resource_name> <resource_id>   # to import existing resources into terraform

      # aws manual instance to terrafrom 
        resource "aws_instance" "my_ec2_instance" {
          ami = "unknown"
          instance_type = "unknown"
        }
      # terrafrom import aws_instance.new aws_instance "instance id" 
        #terraform state list  
        #terraform show aws_instance.new


        # terraform woerkspaces list              # to list all workspaces
        # * default                               # current workspace like "main branch"
        # terraform workspace new dev             # create new workspace named "dev"
           # terraform state list                 # it did not show any resources because its a new workspace
                 # terraform workspace select dev          # switch to workspace named "dev"
        # terraform workspace select default         # switch back to default workspace
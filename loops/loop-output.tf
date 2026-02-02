output "ec2_public_ip" {
    description = "Public IP address of the EC2 instance"          # description of the output
    value       = aws_instance.my_ec2_instance[*].public_ip           # value to be outputted
  
}

# any one therese outputs are enough

# output private ip address of ec2 instance  

output "ec2_public_dns" {
    description = "Public DNS of the EC2 instance"                 # description of the output
    value       = aws_instance.my_ec2_instance.public_dns          # value to be outputted
}

# output private ip address of ec2 instance

output "ec2_private_ip" {
    description = "Private IP address of the EC2 instance"         # description of the output
    value       = aws_instance.my_ec2_instance.private_ip          # value to be outputted
}
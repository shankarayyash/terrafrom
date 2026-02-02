output "ec2_public_ip" {
    value = [
        for instance in aws_instance.my_ec2_instance : instance.public_ip
    ]
}
output "ec2_private_ip" {
    value = [
        for instance in aws_instance.my_ec2_instance : instance.private_ip
    ]
}
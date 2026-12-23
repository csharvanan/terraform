output "instance_id" {
    value = aws_instance.public-ec2-instance
}

output "instance_name" {
    value = aws_instance.public-ec2_instance.tags["Name"]
}

output "subnet" {
    value = aws_subnet.public-subnet
}

output "route_table" {
    value = aws_route_table.public-route-table 
}

output "internet_gatway" {
    value = aws_internet_gateway.public-internet-gateway
}

output "security_group" {
    value = aws_security_group.public-security-group
}
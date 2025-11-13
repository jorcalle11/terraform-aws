output "bucket_name" {
  description = "The name of the S3 bucket"
  value       = aws_s3_bucket.demo_bucket.bucket
}

output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.open_web_ui.id
}

output "public_subnet_id" {
  description = "The ID of the public subnet"
  value       = [aws_subnet.public_subnet_a.id, aws_subnet.public_subnet_b.id]
}

output "security_group_id" {
  description = "The ID of the security group allowing SSH and HTTP"
  value       = aws_security_group.allow_ssh_http.id
}

output "key_pair_name" {
  description = "The name of the EC2 key pair"
  value       = aws_key_pair.my_public_ssh_key.key_name
}

output "instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.demo_ubuntu.id
}

output "ec2_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.demo_ubuntu.public_ip
}

output "ec2_public_dns" {
  description = "The public DNS of the EC2 instance"
  value       = aws_instance.demo_ubuntu.public_dns
}

output "aws_lb_dns_name" {
  description = "The DNS name of the AWS Load Balancer"
  value       = aws_lb.web_alb.dns_name
}

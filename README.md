# Terraform AWS Assignment

## Part 1 - Single EC2
Flask + Express on same instance

cd part1-single-ec2
terraform init
terraform apply

Access:
http://<IP>:3000
http://<IP>:5000


## Part 2 - Two EC2
Flask and Express on separate instances

cd part2-multi-ec2
terraform init
terraform apply

Access:
http://<express-ip>:3000

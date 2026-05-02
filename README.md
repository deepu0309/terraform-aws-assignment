# 🚀 AWS Terraform Assignment — Flask + Express Deployment

This project demonstrates deploying a full-stack application (Flask backend + Express frontend with form UI) using multiple AWS approaches.

---

# 📌 Project Overview

The application flow:

User → Express (Frontend Form) → Flask (Backend API) → Response → UI

---

# 🧩 Tech Stack

* Python (Flask)
* Node.js (Express)
* Docker
* AWS EC2
* AWS ECR
* AWS ECS (Fargate)
* AWS ALB
* Terraform

---

# 📁 Project Structure

```
terraform-aws-assignment/
├── part1-single-ec2/
├── part2-multi-ec2/
├── part3-ecs/
│   ├── terraform/
│   ├── flask/
│   └── express/
└── README.md
```

---

# 🔹 Part 1 — Single EC2 Deployment

### 🎯 Objective

Deploy Flask and Express on the **same EC2 instance**

---

## 🚀 Steps

```bash
cd part1-single-ec2
terraform init
terraform apply
```

Enter:

```
key_name = YOUR_KEY_NAME
```

---

## 🌐 Access

```
http://<EC2_PUBLIC_IP>:3000   → Express (Form UI)
http://<EC2_PUBLIC_IP>:5000   → Flask
```

---

## 📌 Notes

* Both apps run on same machine
* Express calls Flask via `localhost`

---

# 🔹 Part 2 — Two EC2 Deployment

### 🎯 Objective

Deploy Flask and Express on **separate EC2 instances**

---

## 🚀 Steps

```bash
cd part2-multi-ec2
terraform init
terraform apply
```

---

## 🌐 Access

```
http://<EXPRESS_PUBLIC_IP>:3000
```

---

## ⚙️ Important Step

Update Express backend URL:

```js
http://<FLASK_PRIVATE_IP>:5000
```

---

## 📌 Notes

* Uses VPC internal communication
* Security groups allow instance-to-instance traffic

---

# 🔹 Part 3 — Docker + ECS + ECR + ALB

### 🎯 Objective

Deploy containerized apps using AWS managed services

---

# 🐳 Step 1 — Build & Push Docker Images

## 🔐 Login to ECR

```bash
aws ecr get-login-password --region ap-south-1 | \
docker login --username AWS --password-stdin <ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com
```

---

## 🐍 Flask

```bash
cd part3-ecs/flask

docker build -t flask .
docker tag flask <ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/flask-repo
docker push <ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/flask-repo
```

---

## 🌐 Express

```bash
cd ../express

docker build -t express .
docker tag express <ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/express-repo
docker push <ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/express-repo
```

---

# 🏗️ Step 2 — Deploy with Terraform

```bash
cd ../terraform

terraform init

terraform apply \
  -var="flask_image=<ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/flask-repo" \
  -var="express_image=<ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/express-repo"
```

---

# 🌐 Step 3 — Access Application

```bash
terraform output alb_dns
```

Open:

```
http://<ALB_DNS>
```

---

# 🎯 Expected Output

* Form UI loads
* Submit name & email
* Response from Flask displayed

---

# 🧠 Architecture

```
User
 ↓
ALB
 ↓
Express Container (3000)
 ↓
Flask Container (5000)
 ↓
Response
```

---

# ⚠️ Common Issues & Fixes

| Issue               | Solution                             |
| ------------------- | ------------------------------------ |
| 503 Error           | Check ECS task & target group health |
| No space error      | Increase EC2 disk to 20GB            |
| Docker push fails   | Login to ECR first                   |
| ALB error           | Use 2 subnets in different AZs       |
| Flask not reachable | Use correct port (5000)              |

---

# 🧹 Cleanup

```bash
terraform destroy
```

---

# 📸 Submission Checklist

* ✅ GitHub repo link
* ✅ EC2 working (Part 1 & 2)
* ✅ ECS running (Part 3)
* ✅ ALB URL working
* ✅ Screenshots

---

# 🎯 Final Outcome

✔ Single EC2 deployment
✔ Multi EC2 architecture
✔ Containerized microservices
✔ Cloud-native deployment with ECS

---

# 🚀 Author

Kuldeep — Software Engineer

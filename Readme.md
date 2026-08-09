## Architecture 


![alt text](image.png)
 
                                   Internet
                                       │
                                       │
                                Route 53 (Optional)
                                       │
                                       ▼
                            Application Load Balancer
                                  (Public Subnet)
                                       │
                  ┌────────────────────┴────────────────────┐
                  │                                         │
          Private Subnet - AZ1                     Private Subnet - AZ2
                  │                                         │
          ECS Tasks (Spring Boot)                  ECS Tasks (Spring Boot)
                  │                                         │
                  └────────────────────┬────────────────────┘
                                       │
                            Service Discovery (Optional)
                                       │
                                       ▼
                    MongoDB EC2 Auto Scaling Group
                          (Private Subnet)
                                       │
                                 EBS Storage

────────────────────────────────────────────────────────────────────────

Public Subnets
--------------
• Internet Gateway
• NAT Gateway
• Application Load Balancer

Private Subnets
---------------
• ECS Cluster
• MongoDB EC2
• CloudWatch Agent
• Fluent Bit / Logstash (if required)

Monitoring
----------
Application Logs
        │
        ▼
CloudWatch Logs
        │
        ├── ELK Stack (ElasticSearch + Logstash + Kibana)
        │
        └── CloudWatch Metrics
                │
                └── CloudWatch Alarms

Security
--------
AWS Secrets Manager
• Database credentials
• API Keys
• TLS Certificates (or ACM for ALB)

IAM Roles
• ECS Task Role
• EC2 IAM Role

Networking
----------
VPC
├── Public Subnet (AZ1)
├── Public Subnet (AZ2)
├── Private Subnet (AZ1)
└── Private Subnet (AZ2)

Internet Gateway
NAT Gateway
Route Tables
Security Groups
NACLs

Auditing
--------
CloudTrail
VPC Flow Logs

Container Registry
------------------
Amazon ECR

CI/CD
-----
GitHub / Bitbucket
      │
      ▼
Jenkins / Tekton
      │
      ▼
Docker Build
      │
      ▼
Push Image to ECR
      │
      ▼
Deploy to ECS

Observability
-------------
OpenTelemetry
Jaeger (optional)
Prometheus (optional)
Grafana (optional)
ELK Stack

# UC13 Design Notes

## Problem
A faulty release once ran for hours before anyone noticed. The goal is to deploy containers so that a bad version is rolled back automatically when error metrics rise.

## Requirements
- Containerized app stored in ECR
- ECS Fargate service using CodeDeploy blue/green with two target groups
- CloudWatch alarms (5xx, latency) attached to the deployment group
- Fully automated pipeline: commit -> build -> scan -> deploy
- Automatic rollback and notification when a bad version is released
- All infrastructure provisioned with Terraform

## Well-Architected mapping
| Pillar | Decision |
|---|---|
| Reliability | Tasks across 2 AZs; ALB health checks; blue/green keeps the old version running until the new one is proven; alarm-based automatic rollback |
| Security | Least-privilege IAM role per service; task security group only accepts traffic from the ALB; Trivy scan blocks HIGH/CRITICAL images; ECR scan on push; encrypted S3 buckets; no access keys in the repo |
| Cost optimization | Fargate (no idle servers); no NAT Gateway (tasks use public subnets with locked-down security groups); small task size (0.25 vCPU / 0.5 GB); 7-day log retention; ECR lifecycle policy; resources destroyed after use |
| Operational excellence | Everything in Terraform with remote state; automated CI/CD; CloudWatch dashboard; SNS notifications |
| Performance efficiency | Canary traffic shifting (10% then 100%); right-sized Fargate tasks; ALB spreads load across tasks |

## Key trade-offs
- Public subnets with public IPs instead of private subnets + NAT: saves roughly $30+/month, and security is kept by the security group. A production system would use private subnets with VPC endpoints.
- Canary 10% for 5 minutes instead of all-at-once: slower releases, but the alarm has time to catch errors before most users are affected.

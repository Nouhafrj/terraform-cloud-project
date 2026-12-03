\# Security Module



\## Description

This module manages security groups and IAM resources for the AWS infrastructure.



\## Resources

\- ALB Security Group

\- Application Security Group

\- Database Security Group

\- EC2 IAM Role

\- EC2 IAM Instance Profile



\## Security Rules

\- ALB accepts HTTP/HTTPS traffic from the Internet.

\- Application instances accept HTTP traffic only from the ALB.

\- Database accepts MySQL traffic only from the application security group.

\- EC2 uses an IAM role with no additional AWS permissions.



\## Inputs

\- project\_name

\- environment

\- vpc\_id



\## Outputs

\- alb\_security\_group\_id

\- app\_security\_group\_id

\- db\_security\_group\_id

\- ec2\_instance\_profile\_name


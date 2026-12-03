\# Load Balancer Module



\## Description

This module creates an Application Load Balancer (ALB) to distribute incoming HTTP/HTTPS traffic across EC2 instances.



\## Resources

\- Application Load Balancer

\- Target Group

\- HTTP Listener

\- Health Checks



\## Inputs

\- project\_name

\- environment

\- vpc\_id

\- public\_subnet\_ids

\- alb\_security\_group\_id



\## Outputs

\- target\_group\_arn

\- load\_balancer\_dns\_name

\- load\_balancer\_arn



\## Architecture

The ALB is deployed in public subnets and forwards traffic to application instances in private subnets.


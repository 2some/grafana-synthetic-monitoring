# Grafana Synthetic Monitoring – Website Uptime Monitoring

## 1. Project Overview

This project demonstrates how to configure Grafana Synthetic Monitoring to monitor website availability and response time.

It also demonstrates Infrastructure as Code (IaC) by using Terraform to manage Grafana Synthetic Monitoring resources.

## 2. Grafana Cloud Setup

The monitoring environment was configured using Grafana Cloud.

### Setup process

1. Created and accessed a Grafana Cloud account.
2. Opened the Grafana Cloud stack.
3. Accessed Synthetic Monitoring.
4. Enabled Synthetic Monitoring for the Grafana environment.
5. Configured the Synthetic Monitoring access credentials.
6. Selected the available public probe.
7. Created an HTTP monitoring check.

## 3. HTTP Uptime Check Configuration

| Setting | Configuration |
|---|---|
| Check name | website-uptime-check |
| Target | http://51.21.195.129 |
| Protocol | HTTP |
| Request method | GET |
| Probe ID | 20 |
| Status | Enabled |

The check monitors whether the target website is reachable.

## 4. Monitoring and Performance Analysis

Grafana dashboards and metrics were used to monitor website availability and response time.

Metrics used:

- probe_success – monitors successful or failed probes.
- probe_duration_seconds – measures probe response duration.

The monitoring dashboard was used to review uptime and latency.

## 5. Alert Configuration

Two monitoring alert configurations were created:

### Website availability failure
Uses the probe_success metric to identify website availability failures.

### Website high latency
Uses the probe_duration_seconds metric to identify slow responses.

An email contact point named Devops-Email-Alerts was configured in Grafana.

A test notification was sent successfully.

## 6. Terraform – Infrastructure as Code

Terraform was used to manage Grafana Synthetic Monitoring configuration.

### Implementation steps

1. Installed Terraform in Ubuntu on WSL.
2. Created a project directory named synthetic-monitoring.
3. Configured the Grafana Terraform provider.
4. Configured Grafana Cloud credentials using environment variables.
5. Imported the existing Synthetic Monitoring check into Terraform state.
6. Added the monitoring check and alert configuration to Terraform.
7. Initialised Terraform.
8. Validated the Terraform configuration.
9. Executed Terraform plan.
10. Applied the configuration successfully.

### Terraform verification

- Terraform init: Successful
- Terraform validate: Successful
- Terraform import: Successful
- Terraform apply: Successful
- Terraform state list: Confirmed two managed resources
- Terraform plan: No changes detected

## 7. Project Files

- main.tf – Grafana provider and monitoring resources.
- variables.tf – Terraform input variables.
- .gitignore – Excludes sensitive and generated files.
- README.md – Project documentation.

## 8. Security

Grafana service account tokens and Synthetic Monitoring access tokens are sensitive credentials.

They must not be committed to GitHub.

Terraform state files and variable files are excluded using .gitignore.

## 9. Conclusion

This project demonstrates the configuration of Grafana Synthetic Monitoring, website uptime and latency monitoring, email alert configuration, and Infrastructure as Code using Terraform.

The successful Terraform validation and plan confirmed that the infrastructure matched the declared configuration.
EOF

# Linux Service Monitoring and Auto-Recovery System

## Overview

This project is a Linux-based service monitoring solution developed using Shell Scripting and Cron Jobs. The script continuously monitors the health status of a specified Linux service (Nginx in this project) and automatically attempts to restart the service if it is found to be down.

The primary goal of this project is to demonstrate Linux administration, process monitoring, service management, automation, and troubleshooting skills commonly used in DevOps and System Administration roles.

---

## Problem Statement

Critical services such as web servers may stop unexpectedly due to system failures, configuration issues, resource exhaustion, or manual intervention.

Manually checking service availability is inefficient and can increase downtime.

This project automates service monitoring and recovery to improve service availability and reduce operational effort.

---

## Features

* Monitors Linux services using Shell Script
* Detects service failures automatically
* Attempts automatic service restart
* Generates timestamped logs for monitoring activities
* Runs automatically through Cron Scheduler
* Lightweight and easy to deploy
* Supports monitoring of any systemd-managed service

---

## Technologies Used

* Linux (Ubuntu/WSL)
* Bash Shell Scripting
* Cron Jobs
* Systemd
* Nginx

---

## Project Structure

```text
linux-service-monitor/
│
├── monitor.sh
├── logs/
│   └── service_monitor.log
├── README.md
└── .gitignore
```

---

## Workflow

1. Cron executes the monitoring script at scheduled intervals.
2. The script checks whether the target service is active.
3. If the service is running, the status is logged.
4. If the service is down:

   * The failure is logged.
   * An automatic restart is triggered.
   * The restart result is verified and logged.
5. Logs can be reviewed for troubleshooting and auditing purposes.

---

## Sample Log Output

```text
2026-06-15 20:22:18 : nginx is RUNNING
2026-06-15 20:22:48 : nginx is RUNNING
2026-06-15 20:23:18 : nginx is DOWN. Restarting...
2026-06-15 20:23:23 : nginx restarted SUCCESSFULLY
```

---

## Cron Configuration

Example cron configuration:

```bash
* * * * * /bin/bash /path/to/monitor.sh
```

This executes the monitoring script every minute.

---

## Skills Demonstrated

* Linux Administration
* Shell Scripting
* Service Management using systemctl
* Process Monitoring
* Task Scheduling using Cron
* Logging and Troubleshooting
* Automation and Self-Healing Systems

---

## Future Enhancements

* Email Notifications
* Slack/Microsoft Teams Alerts
* Multi-Service Monitoring
* CPU and Memory Usage Monitoring
* Health Check using HTTP Endpoints
* Log Rotation and Archiving
* Dashboard Integration

---

## Business Impact

This solution helps reduce service downtime by automatically detecting failures and recovering services without manual intervention. It provides a foundation for implementing self-healing infrastructure practices commonly used in modern DevOps environments.

---

## Author

**Ganesh Karthikeyan**

DevOps & Platform Support Engineer with experience in GitLab Administration, Azure, Artifactory, Black Duck, Linux, and DevOps Automation.


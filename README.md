# Azure Highly Available Web Application

A highly available web application deployed on Microsoft Azure using two Ubuntu Virtual Machines, Nginx, and Azure Load Balancer. This project demonstrates backend load balancing, health monitoring, and application failover.

## Project Overview

The objective of this project is to deploy a web application across two Linux virtual machines and use Azure Load Balancer to distribute incoming HTTP traffic between healthy backend servers.

The project demonstrates how cloud infrastructure can improve application availability and maintain service continuity when one web server becomes unhealthy.

## Architecture

```text
                    Internet
                       |
                       |
              Azure Load Balancer
                       |
                HTTP Load Balancing
                       |
              Backend Pool (Port 80)
                  /          \
                 /            \
          Web Server 1     Web Server 2
          Ubuntu Linux     Ubuntu Linux
          Nginx            Nginx
          Website          Website
```

## Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud infrastructure |
| Azure Virtual Network | Network connectivity |
| Azure Virtual Machines | Hosting web servers |
| Ubuntu Linux | Server operating system |
| Nginx | Web server |
| Azure Load Balancer | Traffic distribution |
| Health Probe | Backend health monitoring |
| SSH | Remote server administration |
| HTML / CSS | Website development |
| Git & GitHub | Version control and documentation |

## Project Implementation

### Phase 1: Infrastructure Setup

- Created an Azure Resource Group.
- Created a Virtual Network.
- Configured the required subnet.
- Prepared the cloud networking environment.

**Screenshots:** `screenshots/phase-01-infrastructure/`

### Phase 2: Virtual Machine Deployment

- Created two Ubuntu Linux Virtual Machines.
- Configured VM networking.
- Configured SSH access.
- Verified connectivity to both servers.

**Screenshots:** `screenshots/phase-02-virtual-machines/`

### Phase 3: Nginx Configuration

- Installed Nginx on both virtual machines.
- Started and enabled the Nginx service.
- Verified service status.
- Confirmed that both servers were ready to host the application.

**Screenshots:** `screenshots/phase-03-nginx-configuration/`

### Phase 4: Website Deployment

- Created a custom web page using HTML and CSS.
- Deployed the website on Web Server 1.
- Deployed the website on Web Server 2.
- Verified that both servers served the application independently.

**Screenshots:** `screenshots/phase-04-website-deployment/`

### Phase 5: Azure Load Balancer

- Created an Azure Load Balancer.
- Configured the frontend public IP.
- Prepared the backend traffic distribution configuration.

**Screenshots:** `screenshots/phase-05-load-balancer/`

### Phase 6: Backend Pool and Inbound Rules

- Added both web servers to the backend pool.
- Configured the HTTP load-balancing rule.
- Configured frontend and backend ports.
- Enabled incoming HTTP traffic through the Load Balancer.

**Screenshots:** `screenshots/phase-06-backend-and-inbound-rules/`

### Phase 7: Health Probe and Failover Testing

- Configured an HTTP health probe.
- Verified backend health status.
- Accessed the application through the Load Balancer public IP.
- Stopped Nginx on one backend to simulate a web server failure.
- Verified that the Load Balancer could direct new traffic to the healthy backend.
- Restored the stopped service and verified recovery.

**Screenshots:** `screenshots/phase-07-health-probe-and-failover/`

## Failover Testing

The project includes a practical failure simulation to demonstrate application availability.

| Test | Expected Result |
|---|---|
| Both web servers healthy | Both backends eligible for traffic |
| Web Server 1 stopped | Traffic directed to healthy Web Server 2 |
| Web Server 2 stopped | Traffic directed to healthy Web Server 1 |
| Failed server restored | Backend becomes healthy again after successful probes |

**Note:** Azure Load Balancer uses a flow-based distribution algorithm. Requests are not guaranteed to alternate between servers in strict round-robin order. Existing connections may also behave differently during failover.

## Project Structure

```text
azure-high-availability-web-app/
│
├── README.md
│
├── screenshots/
│   ├── phase-01-infrastructure/
│   ├── phase-02-virtual-machines/
│   ├── phase-03-nginx-configuration/
│   ├── phase-04-website-deployment/
│   ├── phase-05-load-balancer/
│   ├── phase-06-backend-and-inbound-rules/
│   └── phase-07-health-probe-and-failover/
│
├── website/
│   ├── index.html
│   └── style.css
│
└── documentation/
    └── project-notes.md
```

## Key Learnings

Through this project, I gained practical experience with:

- Deploying Linux infrastructure on Microsoft Azure.
- Configuring virtual networks and virtual machines.
- Installing and managing Nginx.
- Hosting a web application on multiple servers.
- Configuring Azure Load Balancer.
- Managing backend pools and health probes.
- Performing application failure simulations.
- Understanding high availability and fault tolerance.

## Conclusion

This project demonstrates a practical implementation of a highly available web application using Microsoft Azure.

By deploying two independent web servers behind an Azure Load Balancer, the infrastructure can continue serving new requests when one backend becomes unhealthy, provided another healthy backend is available.

## Author

**Shaheen Sardar**

Cloud & DevOps Engineer | Azure | AWS | Linux | Infrastructure Automation

## References

- [Microsoft Azure Documentation](https://learn.microsoft.com/en-us/azure/)
- [Azure Load Balancer Documentation](https://learn.microsoft.com/en-us/azure/load-balancer/)
- [Azure Health Probes](https://learn.microsoft.com/en-us/azure/load-balancer/load-balancer-custom-probe-overview)
- [Nginx Documentation](https://nginx.org/en/docs/)

---

**Project:** Azure Highly Available Web Application  
**Platform:** Microsoft Azure  
**Focus:** Cloud Infrastructure | High Availability | Load Balancing | Linux Administration
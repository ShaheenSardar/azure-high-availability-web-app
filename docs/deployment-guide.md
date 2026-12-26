# Deployment Guide

## 1. Project Prerequisites

- Microsoft Azure account
- Azure Virtual Network
- Two Ubuntu virtual machines
- SSH access to both virtual machines
- Nginx web server
- Azure Load Balancer

## 2. Infrastructure Setup

1. Create an Azure Resource Group.
2. Create a Virtual Network.
3. Create a subnet for the web servers.

## 3. Virtual Machine Deployment

1. Deploy the first Ubuntu VM named `web1`.
2. Deploy the second Ubuntu VM named `web2`.
3. Configure SSH access.
4. Verify connectivity to both VMs.

## 4. Nginx Configuration

Install Nginx on both virtual machines.

```bash
sudo apt update
sudo apt install nginx -y
sudo systemctl enable nginx
sudo systemctl start nginx
```

Verify Nginx:

```bash
sudo systemctl status nginx
```

## 5. Website Deployment

Deploy the website files to both virtual machines.

Verify that the website loads successfully from each VM.

## 6. Azure Load Balancer Configuration

1. Create an Azure Load Balancer.
2. Configure a frontend public IP.
3. Create a backend pool.
4. Add `web1` and `web2` to the backend pool.
5. Configure an HTTP health probe.
6. Create an HTTP load-balancing rule.

## 7. Health Probe and Failover Testing

1. Verify that both backend VMs are healthy.
2. Access the application using the Load Balancer public IP.
3. Stop Nginx on one backend VM.
4. Check the backend health status in Azure.
5. Test application access through the Load Balancer.
6. Restart Nginx and verify recovery.

## 8. Final Verification

- Both VMs are running.
- Nginx is active on both VMs.
- The website is accessible through the Load Balancer.
- The backend pool contains both VMs.
- The health probe reports backend status correctly.
- Failover behavior has been tested.

## Important Note

Actual deployment settings, including ports, probe paths, and network rules, should match the configuration used in the Azure environment.
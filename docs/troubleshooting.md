# Troubleshooting Guide

This document covers common issues encountered while deploying the Azure Highly Available Web Application.

## 1. Nginx Service Is Not Running

**Symptom:** Website does not load from a virtual machine.

**Diagnosis:**

```bash
sudo systemctl status nginx
```

**Fix:**

```bash
sudo systemctl start nginx
sudo systemctl enable nginx
```

## 2. Website Returns 403 Forbidden

**Symptom:** Nginx displays a 403 Forbidden error.

**Diagnosis:**

```bash
ls -la /var/www/html
```

**Fix:**

Check website file permissions and ensure the Nginx web root contains an accessible `index.html`.

## 3. Website Returns 404 Not Found

**Symptom:** The requested website page cannot be found.

**Diagnosis:**

```bash
ls -la /var/www/html
```

**Fix:**

Verify that `index.html` exists in the configured Nginx web root.

## 4. Backend VM Is Unhealthy

**Symptom:** Azure Load Balancer reports an unhealthy backend.

**Diagnosis:**

```bash
sudo systemctl status nginx
curl -I http://localhost
```

**Fix:**

- Verify Nginx is running.
- Check the health probe configuration.
- Verify the required port is allowed.
- Confirm the backend VM is running.

## 5. SSH Connection Fails

**Symptom:** Unable to connect to a virtual machine using SSH.

**Diagnosis:**

Check the VM public IP, SSH key, and inbound network security rules.

**Fix:**

- Verify the correct public IP.
- Use the correct SSH private key.
- Confirm SSH access is allowed.
- Ensure the VM is running.

## 6. Load Balancer Does Not Serve the Website

**Symptom:** Application is unavailable through the Load Balancer public IP.

**Diagnosis:**

Check:

- Frontend IP configuration.
- Backend pool membership.
- Health probe status.
- Load-balancing rule.
- Network security rules.

**Fix:**

Correct any misconfigured components and test the application again.

## 7. Useful Diagnostic Commands

Check Nginx:

```bash
sudo systemctl status nginx
```

Check listening ports:

```bash
sudo ss -tulpn
```

Test the local website:

```bash
curl -I http://localhost
```

View Nginx logs:

```bash
sudo tail -n 50 /var/log/nginx/error.log
```

## Conclusion

Systematic troubleshooting helps identify issues in the web servers, network configuration, health probes, and Azure Load Balancer.
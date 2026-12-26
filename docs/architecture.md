# Architecture

## 1. Project Overview

This project demonstrates a highly available web application hosted on two Ubuntu virtual machines in Microsoft Azure.

Both virtual machines run Nginx and serve the website through an Azure Load Balancer.

## 2. Architecture Diagram

```mermaid
flowchart TD
    A[Internet User] --> B[Azure Load Balancer]
    B --> C[Frontend Public IP]
    C --> D[HTTP Load Balancing Rule]
    D --> E[Backend Pool]
    E --> F[Web1 - Ubuntu + Nginx]
    E --> G[Web2 - Ubuntu + Nginx]
    H[HTTP Health Probe] --> F
    H --> G
```

## 3. Azure Components

- **Resource Group:** Contains the project resources.
- **Virtual Network:** Provides network connectivity.
- **Subnet:** Hosts the virtual machines.
- **Web1:** First Ubuntu virtual machine running Nginx.
- **Web2:** Second Ubuntu virtual machine running Nginx.
- **Azure Load Balancer:** Distributes incoming traffic across backend instances.
- **Backend Pool:** Contains Web1 and Web2.
- **Health Probe:** Checks backend availability.
- **Load Balancing Rule:** Handles incoming HTTP traffic.

## 4. Traffic Flow

1. A user accesses the Load Balancer public IP.
2. Azure Load Balancer receives the HTTP request.
3. The load-balancing rule directs eligible traffic to a healthy backend.
4. Nginx serves the website from the selected VM.
5. The health probe monitors backend availability.
6. An unhealthy backend is excluded from new eligible flows.

## 5. High Availability

The application uses two backend virtual machines to provide redundancy.

If one backend becomes unhealthy, Azure Load Balancer can direct new eligible flows to the remaining healthy backend.

## 6. Important Note

Azure Load Balancer uses flow-based distribution. It does not guarantee strict round-robin distribution between virtual machines.
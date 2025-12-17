# devops-api

## 🎯 Objetivo

API interna para X. Optimizada para entornos Kubernetes.

## 🧱 Arquitectura

- App: Node.js
- Runtime: Docker
- Orquestación: Kubernetes
- Ingress: Nginx
- Secrets: Kubernetes Secrets (evaluar Vault)

## 🔐 Decisiones clave

- No root containers (seguridad)
- Requests/Limits obligatorios (estabilidad)
- Probes HTTP en /health

## ⚠️ Límites conocidos

- No soporta tráfico > 5k RPS sin HPA
- Stateful writes requieren volumen RW

## 🚀 Cómo ejecutar

- docker build -t devops-api:latest .
- docker run -d -p 3000:3000 --name devops-api-latest devops-api:latest

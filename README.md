# k3s-platform

Meine persönliche Kubernetes-Plattform: ein Single-Node-K3s-Cluster auf Hetzner Cloud, betrieben nach dem GitOps-Prinzip. Darauf läuft meine Website.

| Komponente | Zweck |
|---|---|
| Ansible | Server-Einrichtung, SSH-Härtung und K3s-Installation (idempotent) |
| K3s + Traefik | Kubernetes-Distribution und Ingress |
| Argo CD (App of Apps) | gleicht den Cluster mit diesem Repository ab |
| Helm | eigenes Chart für die Website |
| cert-manager + Let's Encrypt | automatische TLS-Zertifikate |
| GitHub Actions + GHCR | baut das Container-Image und aktualisiert den Tag im Repository |

## Ablauf eines Deployments

1. Eine Änderung an `website/` wird nach `main` gepusht.
2. GitHub Actions baut das Image, pusht es nach `ghcr.io` und schreibt den neuen Tag in `charts/website/values.yaml`.
3. Argo CD erkennt die Änderung und rollt die neue Version per Rolling Update aus.

## Aufbau

```
ansible/     Server vorbereiten und K3s installieren
bootstrap/   einmalige Installation von Argo CD
argocd/      Argo-CD-Anwendungen
charts/      Helm-Chart der Website
cluster/     gemeinsame Cluster-Konfiguration
website/     Dockerfile und statische Seite
```

## Installation

```bash
cd ansible
cp inventory.ini.example inventory.ini   # Server-IP eintragen
ansible-playbook site.yml -e ansible_user=root
```

Danach `bootstrap/install-argocd.sh` einmalig auf dem Server ausführen. Alle weiteren Änderungen laufen über Git.

## Geplant

- Monitoring mit Prometheus und Grafana
- Backup und Restore-Test

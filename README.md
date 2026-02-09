# Lab Observabilité Kubernetes

[![License: CC BY-SA 4.0](https://img.shields.io/badge/License-CC%20BY--SA%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by-sa/4.0/)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Soutenir-ff5f5f?logo=ko-fi)](https://ko-fi.com/stephanerobert89902)

Formation complète **observabilité sur Kubernetes** — de l'installation Minikube à la plateforme de production.

## Objectif

Construire **brique par brique** une plateforme d'observabilité complète :

1. Déployer une application instrumentée (métriques + logs + traces)
2. Maîtriser Prometheus et PromQL
3. Visualiser avec Grafana
4. Configurer l'alerting
5. Centraliser les logs avec Loki
6. Tracer les requêtes avec Tempo
7. Corréler les 3 signaux
8. Préparer la production

## Prérequis

- **Minikube** (ou un cluster Kubernetes)
- **Helm** v3+
- **kubectl**
- **10 Go de RAM disponibles** (l'OTel Demo + stack observabilité sont gourmands)

## Démarrage rapide

```bash
# 1. Cloner le repo
git clone https://github.com/stephrobert/lab-observability.git
cd lab-observability

# 2. Vérifier les prérequis
./00-setup/verify.sh

# 3. Démarrer Minikube (10 Go RAM recommandés)
minikube start --memory=10240 --cpus=4 --driver=docker

# 4. Suivre la formation module par module
```

## Structure

```
lab-observability/
├── 00-setup/           # Scripts d'installation
├── 01-demo-app/        # OpenTelemetry Demo (application instrumentée)
├── 02-prometheus/      # Prometheus + PromQL
├── 03-grafana/         # Dashboards + provisioning
├── 04-alerting/        # Alertmanager + règles
├── 05-loki/            # Logs + Promtail + LogQL
└── scripts/            # Utilitaires
```

## Formation

Chaque dossier correspond à un module de la formation :

👉 **https://blog.stephane-robert.info/docs/observabilite/labs/**

| Module | Contenu | Durée |
|--------|---------|-------|
| 00 | Setup Minikube + Helm | 20 min |
| 01 | Déployer l'application démo | 30 min |
| 02 | Prometheus & PromQL | 90 min |
| 03 | Grafana dashboards | 60 min |
| 04 | Alerting | 45 min |
| 05 | Loki & logs | 60 min |

**Total : ~5h de formation**

## Application démo

On utilise **OpenTelemetry Demo** — une application e-commerce microservices qui expose nativement :

- **Métriques** Prometheus (`/metrics`)
- **Logs** structurés JSON
- **Traces** OpenTelemetry (OTLP)

Services inclus : frontend, cart, checkout, payment, shipping, ad, recommendation, etc.

## Commandes utiles

```bash
# Démarrer Minikube (10 Go RAM recommandés)
minikube start --memory=10240 --cpus=4

# Arrêter (sans perdre les données)
minikube stop

# Supprimer (reset complet)
minikube delete

# Accéder aux services
minikube service list

# Dashboard Kubernetes
minikube dashboard
```

## Nettoyage

```bash
# Supprimer tous les namespaces de la formation
kubectl delete ns observability otel-demo

# Ou reset complet Minikube
minikube delete
```

## Contribuer

Les contributions sont les bienvenues ! Consultez le [guide de contribution](contributing.md) pour plus de détails.

## Soutenir le projet

Si ce projet vous est utile, vous pouvez me soutenir sur [Ko-fi](https://ko-fi.com/stephanerobert89902).

## Licence

Ce projet est sous licence [Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)](LICENSE).

Vous êtes libre de :
- **Partager** — copier et redistribuer le contenu
- **Adapter** — transformer et créer à partir du contenu

Sous les conditions suivantes :
- **Attribution** — Vous devez créditer l'auteur
- **Partage dans les mêmes conditions** — Si vous transformez ce contenu, vous devez le distribuer sous la même licence

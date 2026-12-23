# Devoir Kubernetes — DevOps avancé (M2 / Ingénieur 2, ISI Dakar)

| Champ | Valeur |
|---|---|
| Nom et prénom | YANGASSO Jean Yves Yowane |
| Matricule | 411-23-397/ISI (paramètres : `41123397`) |
| Cluster utilisé | Docker Desktop (Kubernetes v1.34.1) |
| Empreinte n° 1 (début) | `8006475e6733` |
| Empreinte n° 2 (après reconstruction) | `ad6ab6e1cd93` |

> Le sujet complet (consignes, exercices, barème) est fourni par l'enseignant.
> Ce dépôt contient les scripts dont vous avez besoin. **Ne modifiez pas `scripts/`.**

## Démarrer

Terminal **bash** obligatoire : WSL2 (Ubuntu) sous Windows, `bash` sous macOS, terminal standard sous Linux.
Kubernetes doit être activé dans Rancher Desktop (recommandé) ou Docker Desktop.

```bash
git clone https://github.com/<votre-compte>/devoir-k8s-<matricule>.git
cd devoir-k8s-<matricule>
git config user.name "Prénom NOM"; git config user.email "vous@exemple.sn"
script -q preuves/session.log                 # journal : obligatoire, à garder ouvert
source scripts/params.sh <matricule>          # paramètres personnels + invite personnalisée
./scripts/setup-cluster.sh                     # StorageClass + metrics-server
kubectl apply -f k8s/00-namespace.yaml
./scripts/empreinte.sh 1
```

Reconstruction (fin de l'exercice 3) :

```bash
kubectl delete ns $NS --wait
kubectl apply -f k8s/00-namespace.yaml && bash k8s/02-secret.sh && kubectl apply -f k8s/
./scripts/empreinte.sh 2
```

Vous pouvez commiter depuis le journal. À la fin, tapez `exit` pour fermer le journal, puis faites le dernier commit.

## Organisation du dépôt

| Dossier | Contenu |
|---|---|
| `scripts/` | scripts fournis (paramètres, préparation, empreinte, panne) |
| `k8s/` | **vos** manifestes, un fichier par exercice, préfixés : `00-`, `01-`, `02-`, `10-`, `20-`, `30-`, `40-`, `41-`, `50-`, `60-` |
| `preuves/` | journaux `session-*.log`, `empreinte-s*.txt`, `charge.log`, `chronologie.md` |
| `rapport/` | `rapport-<matricule>.pdf` (captures + réponses) |

## Règles de commit

- Au moins **un commit par exercice**, message `exN : …`, poussé immédiatement (`git push`).
- Poussez régulièrement : seuls les commits poussés pendant le créneau comptent.
- Aucun mot de passe ni jeton dans le dépôt.
- Le dernier commit porte le tag `rendu` : `git tag rendu && git push --tags`.

## Manifestes

| Fichier | Contenu |
|---|---|
| `00-namespace.yaml` | Namespace `ex-41123397` |
| `01-quota.yaml` | ResourceQuota et LimitRange |
| `02-config.yaml`, `02-secret.sh` | ConfigMap `etudiant` ; Secret `db-secret` (mot de passe saisi au clavier) |
| `10-api.yaml` | API : 3 réplicas, limite 96Mi, sondes, Service et HPA (3 à 6) |
| `20-front.yaml` | Front nginx : 2 réplicas, NodePort 30497 |
| `30-postgres.yaml` | PostgreSQL (StatefulSet, volume de 1Gi) et Adminer, NodePort 31497 |
| `40-rbac.yaml`, `41-netpol.yaml` | ServiceAccount `auditeur` en lecture seule ; NetworkPolicy |
| `50-worker.yaml` | Worker corrigé (clé `token` au lieu de `TOKEN`) |
| `60-expert.yaml` | API à 4 réplicas, `preStop`, PodDisruptionBudgets |

## Résultats de la session du 23 décembre 2026

| Exercice | Résultat |
|---|---|
| 1. Configuration | Quota, limites et Secret en place |
| 2. API | 3 Pods prêts pendant la mise à jour défaillante ; historique 1, 3, 4 |
| 3. Front | Requêtes réparties entre les 3 Pods ; « Version 2 » appliquée |
| Reconstruction | Tous les Pods prêts, nouvelle empreinte |
| 4. PostgreSQL | Données conservées après suppression de `postgres-0` |
| 5. Diagnostic | `CreateContainerConfigError` corrigée, worker en 1/1 |
| 6. Sécurité | RBAC : `yes`, `no`, `no` ; NetworkPolicy créées mais non appliquées par Docker Desktop |
| 7. Maintenance | 628 requêtes sur 628 en code 200 ; drain arrêté par les PDB après 90 s, comme attendu |

Accès : front sur http://127.0.0.1:30497, Adminer sur http://127.0.0.1:31497.

## Reste à faire

- [ ] Captures à reprendre : C05, C09, C10, C11, C15, C16, C18, C20
- [ ] Capture C03 et rapport PDF à ajouter
- [ ] `preuves/chronologie.md`

# Chronologie de l'exercice 7 (23 décembre 2026)

Reconstituée après la session à partir des heures de l'invite dans `session.log` et de celles de `charge.log`.
L'invite donne l'heure à laquelle elle s'affiche : chaque action est donc située entre deux invites.

| Heure | Action | Résultat |
|---|---|---|
| 20:30:50 | Début de la charge | Première requête en 200 |
| entre 20:30:43 et 20:30:57 | Mise à jour de l'API : `VERSION=3` | Terminée à 20:31:04 |
| entre 20:31:04 et 20:31:06 | `rollout restart` du front | Terminé à 20:31:12 |
| après 20:31:12 | Début du drain (délai de 90 s) | Évictions bloquées par les PDB |
| 20:32:48 | Fin du drain | Délai dépassé, comme attendu |
| entre 20:32:48 et 20:32:55 | `uncordon` du nœud | API et front prêts à 20:33:01 |
| 20:33:15 | Fin de la charge | 628 requêtes, 628 en 200 |

Un premier essai (20:26 à 20:29) a été refait : la charge interrogeait vraisemblablement une adresse vide et ne donnait que des `000`.

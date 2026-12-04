# TaskFlow – Suivi de projet

## Backlog (points)
| US | Description | Points |
|----|-------------|--------|
| US1 | Modèle et liste des tâches | 2 |
| US2 | Formulaire : ajouter / modifier une tâche | 3 |
| US3 | Supprimer une tâche (balayage) | 3 |
| US4 | État partagé (Provider) | 2 |
| US5 | Changer le statut d'une tâche | 2 |
| US6 | Filtre par statut + barre de progression | 3 |
| US7 | Sauvegarde locale (JSON) | 3 |
| US8 | Tests unitaires | 2 |
| US10 | Détail, routes nommées, confirmation de suppression | 5 |
| US11 | Thème clair/sombre | 3 |
| US12 | Animations | 2 |

## Kanban (fin du Sprint 5)
| À faire | En cours | Terminé |
|---------|----------|---------|
| - | - | Sprint 0, US1, US2, US3, US4, US5, US6, US7, US8, US10, US11, US12 |

Le Sprint 6 (recherche, responsive, tests de widgets) n'est pas réalisé : il n'était pas demandé.

## Points par sprint
| Sprint | Contenu | Points prévus | Points réalisés |
|--------|---------|---------------|-----------------|
| 0 | Préparation (projet, dépôt GitHub, dépendances) | - | - |
| 1 | US1 : modèle et liste | 2 | 2 |
| 2 | US2 : formulaire, US3 : suppression | 6 | 6 |
| 3 | US4 : Provider, US5 : statuts, US6 : filtre et progression | 7 | 7 |
| 4 | US7 : sauvegarde JSON, US8 : tests unitaires | 5 | 5 |
| 5 | US10 : détail et routes nommées, US11 : thème, US12 : animations | 10 | 10 |

## Vélocité
- Sprint 1 : 2 points
- Sprint 2 : 6 points
- Sprint 3 : 7 points
- Sprint 4 : 5 points
- Sprint 5 : 10 points
- Total : 30 points sur 30
- Vélocité moyenne : 6 points par sprint

## Rétrospective Sprint 1
- Ce qui a bien marché : la liste s'affiche sur l'émulateur, couleurs de priorité et date en retard.
- Ce qui a posé problème : Mode développeur Windows, connexion au bon compte GitHub (YTA044).
- À améliorer : tester sur l'émulateur dès le début de chaque sprint.

## Rétrospective Sprint 2
- Ce qui a bien marché : formulaire avec validation, ajout, suppression par balayage.
- Ce qui a posé problème : la modification et la règle des 3 caractères avaient été oubliées, ajoutées au Sprint 3.
- À améliorer : relire l'énoncé du TP avant de coder chaque sprint.

## Rétrospective Sprint 3
- Ce qui a bien marché : Provider, filtres et barre de progression mis à jour automatiquement.
- Ce qui a posé problème : bien distinguer context.watch (lire) et context.read (agir).
- À améliorer : relire les notions du sprint avant de coder.

## Rétrospective Sprint 4
- Ce qui a bien marché : les tâches sont conservées après un redémarrage complet, 4 tests unitaires passent.
- Ce qui a posé problème : le tag sprint-4 avait été posé avant le commit, il a fallu le déplacer.
- À améliorer : faire le commit avant de poser le tag.

## Rétrospective Sprint 5
- Ce qui a bien marché : page de détail, routes nommées, confirmation de suppression, thème clair/sombre conservé et animations.
- Ce qui a posé problème : sprint le plus chargé (10 points), beaucoup de fichiers modifiés en même temps.
- À améliorer : découper un gros sprint en deux pour mieux lisser la vélocité.

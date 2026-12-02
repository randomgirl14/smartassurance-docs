# Planning du Projet — SmartAssurance

**Méthodologie :** Agile Scrum  
**Durée des Sprints :** 2 semaines  
**Outil de suivi :** Tableau Trello (Product Backlog / Sprint Backlog)

---

## 1. Roadmap globale (Sprints et Revues)

| Étape | Sprint / Revue | Objectifs principaux | Dates (Séances) | Livrables attendus |
| :--- | :--- | :--- | :--- | :--- |
| **1** | **Sprint 0** | **Préparation :** Rédaction du cahier des charges, conception UML, architecture Spring Boot, modélisation BDD. | 14/11/2026 et 21/11/2026 | Cahier des charges, Dossier UML, Schéma d'architecture, Scripts BDD, Squelette Git. |
| **2** | **Sprint 1** | **Développement (Partie 1) :** Page de connexion, gestion des rôles, gestion des clients/assureurs, CRUD des demandes. | 28/11/2026 et 05/12/2026 | Démonstration de la première version fonctionnelle (Login + CRUD) et code sur Git. |
| **3** | **Revue du Sprint 1** | **Présenter une première version fonctionnelle.** | (Fin du Sprint 1) | Démonstration et code sur Git. |
| **4** | **Sprint 2** | **Développement (Partie 2) :** Moteur de règles métier (R1-R6), agent IA (instructions, outils, intégration), tableau de bord coloré. | 12/12/2026 et 19/12/2026 | Version enrichie, démonstration du calcul de score et mise à jour du backlog. |
| **5** | **Revue du Sprint 2** | **Développer et intégrer les fonctionnalités principales.** | (Fin du Sprint 2) | Version enrichie et backlog à jour. |
| **6** | **Revue du Sprint 3 & Qualité** | **Tester, corriger et documenter la solution.** | 26/12/2026 et 02/01/2027 | Tests et documentation technique. |
| **7** | **Préparation Soutenance** | **Structurer le rapport et préparer la présentation.** | (Semaine suivante) | Rapport à 80 % et diaporama. |
| **8** | **Pré-soutenance** | **Répéter la présentation et la démonstration complète.** | (Veille de la soutenance) | Rapport final, présentation et démo. |

---

## 2. Sprint Backlog — Sprint 1 (En cours)

**Objectif du Sprint :** Mettre en place la sécurité (authentification) et les opérations CRUD de base pour les demandes et les clients.

| ID | User Story / Tâche technique | Description | Points |
| :--- | :--- | :--- | :--- |
| **US1.1** | Création de compte | En tant qu'Admin, je veux créer un compte gestionnaire afin qu'il puisse traiter les demandes. | 3 |
| **US1.2** | Connexion | En tant que Gestionnaire, je veux me connecter afin d'accéder à mon espace sécurisé. | 3 |
| **US2.1** | Ajout de demande | En tant que Gestionnaire, je veux ajouter une demande (client, montant, type) afin de l'enregistrer. | 5 |
| **US2.2** | Consultation | En tant que Gestionnaire, je veux voir la liste des demandes afin de les suivre. | 3 |
| **US3.1** | Gestion clients | En tant que Gestionnaire, je veux gérer les clients (personne physique ou société). | 5 |
| **Tech.1** | Configuration Sécurité | Configuration de Spring Security avec hachage des mots de passe via BCrypt. | 3 |
| **Tech.2** | Initialisation | Création d'un `DataInitializer` pour générer les comptes par défaut (Admin + Gestionnaire). | 2 |
| **TOTAL** | | | **24 pts** |

---

## 3. Definition of Done (DoD)

Pour qu'une User Story soit considérée comme "Terminée", elle doit respecter les critères suivants :
- [ ] Le code compile sans erreur (`mvn clean install`).
- [ ] Au moins un test unitaire est écrit pour les services critiques.
- [ ] Le code a été revu (pair programming) et mergé sur la branche `develop`.
- [ ] La documentation technique (README ou commentaires) est à jour.
- [ ] La fonctionnalité a été démontrée avec succès lors de la revue de sprint.
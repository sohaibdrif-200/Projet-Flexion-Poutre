# Répartition du travail en groupe

Cette répartition sert à organiser la production. Elle ne dispense aucun membre de comprendre les hypothèses, les équations principales et les résultats finaux.

| Membre | Responsabilité principale | Livrables à préparer |
|---|---|---|
| Adnane Dibi | Modélisation physique et bibliographie | Hypothèses Euler–Bernoulli, loi de comportement, équilibres, conditions aux limites, références |
| Mohamed Issaad | Analyse fonctionnelle | Espaces de Sobolev, intégrations par parties, Poincaré–Steklov, Lax–Milgram, régularité et stabilité |
| Sohaib Drif | Méthode numérique et MATLAB | Élément d’Hermite, matrices élémentaires, assemblage, résolution, tests et convergence |
| Ilyass Abouabdellah | Résultats, visualisation et intégration du rapport | Scénarios, figures, interprétation, mise en forme LaTeX, README et préparation de la soutenance |

## Travail commun obligatoire

1. Chaque membre relit les quatre conditions d’encastrement et sait expliquer pourquoi l’équation est d’ordre quatre.
2. Le groupe vérifie ensemble les unités SI et la convention de signe.
3. Le code est relu par au moins un autre membre que son auteur.
4. Les résultats publiés doivent être reproductibles à partir des scripts ; aucune valeur calculée manuellement ne doit être présentée comme une sortie MATLAB.
5. Avant la soutenance, chaque membre doit pouvoir expliquer le modèle faible, le rôle de la coercivité et le sens physique de la flèche maximale.

## Flux Git conseillé

- `main` : version stable validée par le groupe.
- `feature/mathematics`, `feature/fem`, `feature/simulation`, `feature/report` : branches de travail.
- Chaque contribution est intégrée par Pull Request après relecture croisée.
- Les fichiers PDF volumineux et les données de simulation doivent être clairement versionnés ; éviter les doublons de fichiers.

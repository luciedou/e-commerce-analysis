![SQL](https://img.shields.io/badge/sql-orange)
![Status](https://img.shields.io/badge/status-in%20progress-yellow)
![License](https://img.shields.io/badge/license-MIT-green)

# Dashboard Analytique E-commerce UK

Projet d'analyse de données e-commerce réalisé avec **PostgreSQL** et **Power BI**.

![Dashboard principal](Visuals/dashboard_overview.png)

## Objectif du projet

Analyser les performances commerciales d'un e-commerce britannique spécialisé dans les cadeaux et articles de décoration sur la période 2010-2011.

## Questions business

Ce projet répond aux questions clés suivantes :

### Performance globale
- Quel est le chiffre d'affaires total généré ?
- Combien de clients et de commandes avons-nous servi ?
- Quel est le panier moyen par commande ?

### Tendances temporelles
- Comment évolue le CA mois par mois ?
- Quels sont les mois les plus performants ?
- Y a-t-il une saisonnalité marquée ?

### Produits & Catégories
- Quels sont les produits best-sellers par CA ?
- Quelles catégories de produits génèrent le plus de revenus ?
- Quel est le panier moyen par catégorie ?

### Géographie
- Quelle est la répartition du CA entre UK et Export ?
- Quels sont les principaux marchés d'exportation ?

---

## Résultats clés

### KPIs globaux
- **8,91 M£** de CA total
- **18 532** commandes
- **4 338** clients uniques
- **480,87£** de panier moyen par commande

### Insights majeurs
 **Pic de ventes en novembre 2011** : 1,16 M£ (13% du CA annuel) — période Black Friday / préparation Noël

 **Marché domestique dominant** : UK = 82% du CA vs 18% Export

 **Top 3 catégories** : Other (4,6M£), Bags (906K£), Vintage (758K£)

 **Produit star** : "PAPER CRAFT LITTLE BIRDIE" avec 168K£ de CA sur une seule commande grossiste

 **Marchés export prioritaires** : Netherlands (285K£), Irlande (265K£), Allemagne (228K£)

![Évolution mensuelle du CA](Visuals/evolution_ca.png)

## Analyse des performances 

1. Forte croissance du chiffre d’affaires au quatrième trimestre
Le chiffre d’affaires augmente progressivement au cours de l’année, avec une accélération nette à partir de septembre et un pic en novembre. Cette tendance suggère un effet de saisonnalité, probablement lié aux événements commerciaux de fin d’année (Black Friday, préparation de Noël).
Insight clé : le Q4 représente la période la plus stratégique et mérite une priorisation marketing.

2. La hausse du chiffre d’affaires est portée par une augmentation du volume de commandes
L’évolution du nombre de commandes suit une tendance similaire à celle du chiffre d’affaires, avec une forte augmentation au dernier trimestre. Cela indique que la croissance ne repose pas uniquement sur une hausse des prix ou du panier moyen, mais principalement sur une augmentation de la demande.
Insight clé : la croissance est saine, car elle est soutenue par le volume.

3. Certaines catégories dominent largement les ventes
Les catégories Romantic, Lighting et Baking génèrent la plus grande part du chiffre d’affaires. À l’inverse, des catégories comme Garden ou Toys & Games contribuent beaucoup moins.
Insight clé : concentrer les efforts marketing et les stocks sur les catégories les plus performantes pourrait maximiser les revenus.

4. Forte concentration du chiffre d’affaires sur un nombre limité de produits
Une petite sélection de produits génère une part importante du chiffre d’affaires total. Cette concentration indique la présence de best-sellers qui jouent un rôle clé dans la performance globale.
Insight clé : sécuriser l’approvisionnement de ces produits est critique pour éviter une perte de revenus.

5. Opportunité d’optimisation sur les périodes plus faibles
Le début d’année montre des performances plus faibles, avec un creux autour de février et avril. Cela peut indiquer une saisonnalité naturelle ou un manque d’actions commerciales.
Insight clé : des campagnes promotionnelles ciblées pourraient réduire ces périodes creuses.

---

## Méthodologie

### Source des données
- **Dataset** : UCI Online Retail (UK E-commerce)
- **Source** : [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/352/online+retail)
- **Période** : Décembre 2010 - Décembre 2011
- **Volume initial** : 541 909 transactions

### Nettoyage des données (PostgreSQL)

**Données supprimées :**
- 9 298 transactions annulées (InvoiceNo commençant par "C")
- 10 624 lignes avec quantités négatives (retours)
- 2 521 lignes avec prix invalides (≤0)
- ~120 000 lignes avec CustomerID manquant

**Dataset final : 397 880 transactions propres (73% des données initiales)**

### Enrichissement des données

**Colonnes calculées :**
- `TotalPrice` = Quantity × UnitPrice
- `Year`, `Month`, `YearMonth` (extraction temporelle)
- `Category` : catégorisation automatique par analyse textuelle des descriptions (11 catégories créées)

**Vues SQL créées :**
- `v_ca_mensuel` : évolution temporelle du CA
- `v_top_produits` : top 10 produits par CA
- `v_top_categories` : performance par catégorie
- `v_performance_pays` : répartition géographique
- `v_kpis_globaux` : indicateurs clés agrégés
- `v_uk_vs_export` : comparaison marché domestique vs export

![Analyse par catégories](Visuals/categories.png)

---

## Structure du projet
```
projet_ecommerce_uk/
├── data_raw/              # Dataset UCI original (.csv)
├── data_clean/              # Données nettoyées exportées
├── sql/                     # Scripts SQL
│   ├── 01_creation_table.sql
│   ├── 02_nettoyage.sql
│   └── 03_vues_analyse.sql
├── powerbi/                 # Fichier Power BI
│   └── Dashboard_Ecommerce_UK.pbix
├── Visuals/             # Captures d'écran du dashboard
└── README.md
```

---

## Technologies utilisées

- **PostgreSQL 16** : stockage, nettoyage, transformations SQL
- **pgAdmin 4** : interface de gestion de base de données
- **Power BI Desktop** : visualisation interactive et dashboard
- **VSCode** : documentation et gestion de projet

---

## Pour reproduire le projet

### 1. Prérequis
- PostgreSQL 16+ installé
- Power BI Desktop installé
- Dataset téléchargé depuis UCI

### 2. Import des données
```sql
-- Créer la base de données
CREATE DATABASE uk_ecommerce;

-- Importer le CSV dans la table transactions
-- (via pgAdmin : Import/Export Data)
```

### 3. Exécution des scripts SQL
```bash
# Dans l'ordre :
psql -d uk_ecommerce -f sql/01_creation_table.sql
psql -d uk_ecommerce -f sql/02_nettoyage.sql
psql -d uk_ecommerce -f sql/03_vues_analyse.sql
```

### 4. Ouverture du dashboard Power BI
- Ouvrir `Dashboard_Ecommerce_UK.pbix`
- Actualiser les données (connexion localhost:5432)

---

## Aperçu du dashboard

### Vue d'ensemble
![Dashboard complet](Visuals/dashboard_overview.png)

### Page méthodologie
![Méthodologie](Visuals/methodologie.png)

---

## Contact

**Lucie DOUEZI**
- Email : lucie.douezi.pro@gmail.com
- [LinkedIn](https://www.linkedin.com/in/lucie-douezi/)

---

## Licence

Projet réalisé à des fins pédagogiques dans le cadre d'une reconversion professionnelle vers la data.
Dataset source : UCI Machine Learning Repository (domaine public).



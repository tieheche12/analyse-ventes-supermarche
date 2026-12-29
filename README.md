# Analyse des ventes et des stocks d'un supermarché

Projet d'analyse de données mené de bout en bout : contrôle de la qualité et nettoyage en **Python**, analyse en **SQL**, puis tableau de bord **Power BI**.

![Tableau de bord Power BI](tableau_de_bord.webp)

## Questions

- Quels produits se vendent le mieux ?
- Lesquels restent en stock ?
- Que faut-il recommander en priorité ?

## Conclusions

1. **Trop de stock sur certains produits frais.** La feta et la laitue ont environ 1,6 fois plus de stock que de ventes. Recommandation : réduire leurs commandes et lancer une promotion.
2. **Des produits demandés au stock limité.** Pour la grenade et le riz jasmin, le stock représente environ 80 % des ventes enregistrées. Recommandation : relever leur seuil de réapprovisionnement.
3. **Les fruits et légumes à commander en premier.** Ils représentent 54 des 140 lignes à commander. Pour 8 des 10 lignes les plus urgentes, la quantité prévue ne suffit pas à revenir au seuil et doit être revue.

## Résultats clés

| Produit | Stock | Ventes | Ratio stock / ventes |
|---|---:|---:|---:|
| Feta | 534 | 324 | 1,65 |
| Laitue | 268 | 166 | 1,61 |
| Thon | 602 | 412 | 1,46 |

| Catégorie | Lignes | À commander | Part |
|---|---:|---:|---:|
| Boissons | 75 | 14 | 18,7 % |
| Produits de la mer | 90 | 16 | 17,8 % |
| Fruits et légumes | 331 | 54 | 16,3 % |
| Céréales et légumineuses | 161 | 25 | 15,5 % |
| Boulangerie | 74 | 10 | 13,5 % |
| Huiles et matières grasses | 77 | 7 | 9,1 % |
| Produits laitiers | 182 | 14 | 7,7 % |

## Données

[Grocery Inventory and Sales Dataset](https://www.kaggle.com/datasets/salahuddinahmedshuvo/grocery-inventory-and-sales-dataset) (Kaggle) : 990 lignes, 16 colonnes. Le fichier n'est pas inclus dans ce dépôt ; il se télécharge depuis Kaggle.

## Principales décisions de nettoyage

| Problème | Décision |
|---|---|
| Prix enregistrés comme du texte (`$4.50`) | Conversion en nombres |
| Une catégorie manquante, deux produits mal classés | Correction |
| 496 lignes sur 990 expirées avant leur réception | Lignes conservées, dates exclues de l'analyse |
| Sept prix irréalistes (dont une banane à 98,43 $) | Signalés et exclus de la valeur du stock |
| Produits arrêtés ou déjà en commande | Exclus des lignes à commander |

## Limites

- Certains champs semblent générés artificiellement : ce projet présente une **méthode**, pas les résultats d'un vrai magasin.
- La période des ventes n'est pas précisée. Le ratio stock / ventes sert à comparer les produits entre eux, pas à estimer un nombre de jours de stock.
- Un même produit apparaît sur plusieurs lignes (121 noms pour 990 lignes).

## Contenu du dépôt

- `analyse_ventes_supermarche.ipynb` : nettoyage et analyse commentés
- `requetes.sql` : les cinq requêtes SQL
- `tableau_de_bord.webp` : capture du tableau de bord Power BI

## Reproduire l'analyse

1. Télécharger le fichier CSV depuis Kaggle.
2. Ouvrir le notebook dans Google Colab.
3. Exécuter toutes les cellules et importer le CSV lorsque Colab le demande.

## Autrice

Tracy Leheche, élève ingénieure à l'ESEO

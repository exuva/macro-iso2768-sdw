# TUTORIEL MACROS SOLIDWORKS
Guide d'utilisation complet

## Table des matières

1. [Macro ISO 2768 - Gestion des tolérances générales](#1-macro-iso-2768)
2. [Macro STEP Export - Export d'assemblages et pièces](#2-macro-step-export)
3. [Macro de réinitialisation des propriétés personnalisées](#3-macro-réinitialisation-des-propriétés)

---

## 1. MACRO ISO 2768
### Gestion des tolérances générales ISO 2768

### Description

Cette macro permet de gérer automatiquement les tolérances générales ISO 2768 dans SolidWorks. Elle offre une interface modeless (non bloquante) qui vous permet de continuer à travailler dans SolidWorks pendant que la fenêtre reste ouverte.

### Fonctionnalités principales

- **Interface modeless** : La fenêtre reste ouverte sans bloquer SolidWorks
- **Aperçu en temps réel** : Visualisation dynamique des valeurs de tolérances
- **Sélection intuitive** :
  - Classe dimensionnelle : f (fine), m (moyenne), c (grossière), v (très grossière)
  - Classe géométrique : H (fine), K (moyenne), L (grossière)
- **Option enveloppe (E)** : Case à cocher pour ajouter la notation (E)
- **Écriture automatique** : Met à jour la propriété "ISO 2768 classe"
- **Bouton PDF** : Accès direct à la norme ISO 2768

### Utilisation

#### ÉTAPE 1 : Ouvrir la macro
1. Ouvrez une pièce, un assemblage ou un plan dans SolidWorks
2. Cliquez sur le bouton "ISO 2768" dans votre barre d'outils
3. La fenêtre modeless s'ouvre

#### ÉTAPE 2 : Configurer les tolérances
1. Sélectionnez la classe dimensionnelle (f, m, c, v)
2. Sélectionnez la classe géométrique (H, K, L)
3. Cochez "Enveloppe (E)" si nécessaire
4. Consultez l'aperçu des valeurs affichées

#### ÉTAPE 3 : Appliquer
1. Cliquez sur "Appliquer"
2. La propriété est automatiquement mise à jour
3. Votre mise en plan se met à jour automatiquement

### Exemples de résultat
- `ISO 2768-mK` : Classe moyenne pour dimensions et géométrie
- `ISO 2768-fH` : Classe fine
- `ISO 2768-cL-(E)` : Classe grossière avec enveloppe

---

## 2. MACRO STEP EXPORT
### Export d'assemblages et pièces en fichier STEP

### Description

Cette macro permet d'exporter automatiquement les assemblages et pièces SolidWorks au format STEP (.step).

### Fonctionnalités principales
- **Export automatique** : Conversion rapide en format STEP
- **Format universel** : Compatible avec tous les logiciels CAO
- **Rapide et simple** : Un clic suffit

### Utilisation

1. Ouvrez une pièce ou un assemblage dans SolidWorks
2. Cliquez sur le bouton "Export STEP"
3. Le fichier est exporté automatiquement dans le même répertoire
4. Un message de confirmation s'affiche

---

## 3. MACRO RÉINITIALISATION DES PROPRIÉTÉS
### Réinitialisation des propriétés personnalisées

### Description

Cette macro est essentielle pour la gestion des anciennes pièces. Elle permet de réinitialiser toutes les propriétés personnalisées pour qu'elles soient conformes aux nouveaux standards.

### 💡 UTILITÉ PRINCIPALE

**Pourquoi cette macro est importante :**

Lorsque vous ouvrez d'anciennes pièces créées il y a plusieurs années, elles peuvent contenir des propriétés obsoletes qui ne correspondent plus aux standards actuels.

Cette macro permet de :
- ✓ Supprimer toutes les anciennes propriétés obsolètes
- ✓ Recréer les propriétés avec les nouveaux standards
- ✓ Garantir la compatibilité avec vos mises en plan actuelles
- ✓ Uniformiser vos pièces selon les dernières normes

**Cette macro est particulièrement utile lorsque :**
- Vous avez mis à jour vos modèles de pièces (.prtdot) et de mises en plan (.drwdot)
- Vous devez réutiliser d'anciennes pièces dans de nouveaux projets
- Vous voulez que les anciennes pièces aient les mêmes propriétés que les nouvelles
- Vous devez créer des mises en plan d'anciennes pièces avec vos cartouches actuels

### Utilisation

#### ÉTAPE 1 : Ouvrir la pièce
1. Ouvrez une ancienne pièce ou assemblage
2. Vérifiez les propriétés actuelles (Fichier > Propriétés > Personnaliser)

#### ÉTAPE 2 : Lancer la macro
1. Cliquez sur le bouton "Réinitialiser propriétés"
2. Une boîte de dialogue de confirmation s'affiche

#### ÉTAPE 3 : Confirmer
1. Cliquez sur "Oui" pour confirmer
2. La macro supprime toutes les propriétés existantes
3. La macro recrée les nouvelles propriétés
4. Le fichier est automatiquement enregistré

### ⚠️ AVERTISSEMENT

Cette macro SUPPRIME toutes les propriétés personnalisées existantes. Assurez-vous de :
- Faire une sauvegarde avant d'exécuter la macro
- Vérifier que vous n'avez pas besoin des valeurs actuelles
- Avoir défini correctement la liste des propriétés dans le code

### Exemple d'utilisation

**Situation :** Vous avez une pièce de 2020 avec :
- "Nom"
- "Matière"
- "Poids"

**Vos nouveaux standards utilisent :**
- "Désignation"
- "Matériau"
- "Masse"
- "ISO 2768 classe"

**La macro va :**
1. Supprimer les anciennes propriétés
2. Créer les nouvelles propriétés (vides)
3. Vous pourrez ensuite créer une mise en plan avec votre cartouche actuel

---

## CONCLUSION

Ces trois macros vous permettent de :

✓ Gérer efficacement les tolérances ISO 2768 (Macro 1)  
✓ Exporter facilement au format STEP (Macro 2)  
✓ Maintenir la cohérence des propriétés dans le temps (Macro 3)

**Liens GitHub :**
- https://github.com/exuva/macro-iso2768-sdw
- https://github.com/exuva/macro-step-sdw

**Auteur :** exuva - Engineer  
**Date :** Janvier 2026

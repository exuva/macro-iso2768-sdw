# Macro ISO 2768 pour SolidWorks

![ISO Logo](logo_iso2768.png)

## Description

Macro SolidWorks en VBA pour la gestion automatisee des tolerances generales ISO 2768. Interface modeless (non bloquante) avec apercu en temps reel des valeurs de tolerances.

## Fonctionnalites

- **Interface modeless** : fenetre non bloquante permettant de continuer a travailler dans SolidWorks
- **Apercu des tolerances** : affichage dynamique des valeurs ISO 2768-1 (dimensionnelles) et ISO 2768-2 (geometriques)
- **Selection intuitive** : choix des classes via ComboBox (f, m, c, v pour dimensionnel / H, K, L pour geometrique)
- **Option enveloppe** : case a cocher pour ajouter `(E)` a la notation
- **Ecriture automatique** : met a jour la propriete personnalisee `ISO 2768 classe` dans la piece/assemblage
- **Lien vers norme** : bouton pour ouvrir le PDF de reference ISO 2768
- **Compatible plans** : fonctionne depuis une piece, un assemblage ou une mise en plan

## Prerequis

- SolidWorks 2024 (ou version compatible VBA7 64-bit)
- Propriete personnalisee `ISO 2768 classe` dans vos modeles de pieces (.prtdot)
- Note liee dans votre cartouche de mise en plan (.drwdot)

## Installation

### 1. Telecharger les fichiers

Telecharger ce repository complet et placer les fichiers dans un dossier reseau partage :

```
\\Serveur\CAD\Macros\ISO2768\
  - ISO2768.swp (macro principale)
  - logo_iso2768.bmp (icone pour bouton)
  - source\ISO-2768.pdf (norme de reference)
```

### 2. Configuration des modeles

#### Modele de piece (.prtdot)

Creer une propriete personnalisee :
- Nom : `ISO 2768 classe`
- Type : Texte
- Valeur : (vide par defaut)

#### Modele de mise en plan (.drwdot)

Dans le cartouche, ajouter une note liee a la propriete :
- Type : Propriete du modele de la vue specifiee dans les proprietes de la feuille
- Propriete : `ISO 2768 classe`

### 3. Ajouter le bouton macro dans SolidWorks

1. Clic droit sur une barre d'outils > **Personnaliser**
2. Onglet **Commandes** > **Macro**
3. Glisser un nouveau bouton dans la barre d'outils
4. Pointer vers `\\Serveur\CAD\Macros\ISO2768\ISO2768.swp`
5. Selectionner la methode : `Module.main`
6. Choisir l'icone : `logo_iso2768.bmp`
7. Info-bulle : "Tolerances ISO 2768"

### 4. Configuration du chemin PDF (optionnel)

Editer la macro et modifier le chemin dans `cmdSource_Click` :

```vba
pdfPath = "\\Serveur\CAD\Normes\ISO\ISO-2768.pdf"
```

## Utilisation

1. Ouvrir une piece, un assemblage ou un plan dans SolidWorks
2. Cliquer sur le bouton **ISO 2768** dans la barre d'outils
3. La fenetre modeless s'ouvre :
   - Choisir la **classe dimensionnelle** (f, m, c, v)
   - Choisir la **classe geometrique** (H, K, L)
   - Cocher **Enveloppe (E)** si necessaire
   - Consulter les valeurs affichees dans les zones de texte
4. Cliquer sur **Appliquer** pour ecrire la propriete
5. Si besoin, cliquer sur **Source (PDF)** pour consulter la norme complete
6. La mise en plan se met a jour automatiquement

## Structure du code

### Module1

- `Sub main()` : point d'entree, ouvre le UserForm en modeless
- Declaration API `ShellExecute` pour ouverture du PDF

### UserForm frmISO2768

- `UserForm_Initialize()` : initialisation des combos et valeurs par defaut
- `cmbClasseDim_Change()` / `cmbClasseGeo_Change()` : mise a jour dynamique
- `MajTexteISO()` : construit le texte final (ex: `ISO 2768-mK-(E)`)
- `MajDimResume()` : affiche les tolerances lineaires selon classe choisie
- `MajGeoResume()` : affiche les tolerances geometriques selon classe choisie
- `cmdAppliquer_Click()` : ecrit la propriete `ISO 2768 classe` dans le modele
- `cmdSource_Click()` : ouvre le PDF ISO 2768
- `cmdFermer_Click()` : ferme la fenetre

## Valeurs de reference ISO 2768

### ISO 2768-1 : Tolerances dimensionnelles

| Classe | 0.5-3 | >3-6 | >6-30 | >30-120 | >120-400 | >400-1000 |
|--------|-------|------|-------|---------|----------|----------|
| f      | ±0.05 | ±0.05| ±0.1  | ±0.15   | ±0.2     | ±0.3     |
| m      | ±0.1  | ±0.1 | ±0.2  | ±0.3    | ±0.5     | ±0.8     |
| c      | ±0.2  | ±0.3 | ±0.5  | ±0.8    | ±1.2     | ±2       |
| v      | -     | ±0.5-1| ±1.5 | ±2.5    | ±4       | -        |

### ISO 2768-2 : Tolerances geometriques

| Classe | Rectitude/Planeite | Symetrie | Perpendicularite | Battement |
|--------|-------------------|----------|------------------|----------|
| H      | 0.02 - 0.4        | ≤0.5     | 0.2 - 0.5        | 0.1      |
| K      | 0.05 - 0.8        | 0.6 - 1  | 0.4 - 1          | 0.2      |
| L      | 0.1 - 1.6         | 0.6 - 2  | 0.6 - 2          | 0.5      |

## Exemples de sortie

- `ISO 2768-mK` : classe moyenne (m) pour dimensions, classe moyenne (K) pour geometrie
- `ISO 2768-fH` : classe fine (f) pour dimensions, classe fine (H) pour geometrie
- `ISO 2768-cL-(E)` : classe grossiere (c), classe grossiere (L), avec option enveloppe

## Troubleshooting

### La fenetre ne s'ouvre pas
- Verifier que la macro est bien enregistree en `.swp`
- Verifier les references VBA (SolidWorks Type Library)

### "Sub or Function not defined" (ShellExecute)
- Verifier que la declaration API est bien dans Module1 (pas dans le UserForm)
- Verifier que c'est bien `Private Declare PtrSafe Function ShellExecute`

### Le PDF ne s'ouvre pas
- Verifier le chemin dans `cmdSource_Click`
- Verifier que le fichier PDF existe

### La propriete n'est pas ecrite
- Verifier que la propriete `ISO 2768 classe` existe dans le modele de piece
- Si lance depuis un plan, verifier qu'il y a au moins une vue de modele

## Contribution

Contributions bienvenues ! Ouvrir une issue ou une pull request.

## Licence

MIT License - voir fichier LICENSE pour details

## Auteur

**exuva** - Macro developpee pour Safran SED STT

## Liens utiles

- [Norme ISO 2768-1](https://www.iso.org/standard/1512.html)
- [Norme ISO 2768-2](https://www.iso.org/standard/17145.html)
- [Documentation SolidWorks API](https://help.solidworks.com/)

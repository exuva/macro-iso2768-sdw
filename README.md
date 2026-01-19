# Macro ISO 2768 – SolidWorks

**Macro VBA pour appliquer et afficher les tolérances générales ISO 2768 directement dans SolidWorks (pièce / assemblage / plan).**

## Ce que fait la macro

- Fenêtre **modeless** pour garder SolidWorks utilisable pendant le réglage des tolérances.
- Sélection des classes dimensionnelles (f, m, c, v) et géométriques (H, K, L) + option enveloppe (E).
- Écrit automatiquement la propriété personnalisée `ISO 2768 classe` et met à jour la mise en plan si le cartouche y est lié.
- Bouton pour ouvrir le PDF de la norme ISO 2768 (chemin configurable dans le code).

## Pré-requis côté modèles

- Modèles pièce / assy avec propriété texte `ISO 2768 classe` (valeur laissée vide par défaut).
- Mise en plan avec une note liée à cette propriété dans le cartouche (propriété du modèle de la vue de référence).

## Mise en place rapide

- Copier `ISO2768.swp`, `logo_iso2768.bmp` et le PDF ISO 2768 dans un dossier réseau commun (ex: `\\Serveur\CAD\Macros\ISO2768\`).
- Dans SolidWorks : ajouter un bouton de macro, pointer sur `ISO2768.swp`, méthode `Module.main`, icône `logo_iso2768.bmp`.
- Dans le code, adapter `pdfPath` dans `cmdSource_Click` vers l'emplacement réel de `ISO-2768.pdf`.

## Utilisation dans SolidWorks

- Ouvrir une pièce / assemblage / mise en plan, cliquer sur le bouton **ISO 2768**.
- Choisir classe dimensionnelle, classe géométrique, cocher (E) si besoin, contrôler les valeurs affichées, puis **Appliquer** pour mettre à jour la propriété et la mise en plan.

## Détails internes (pour debug)

- `Sub main()` ouvre le UserForm en mode modeless, déclaration API `ShellExecute` pour lancer le PDF.
- Le UserForm gère l'init, l'affichage des tableaux ISO 2768-1 / -2, la construction du texte final (`ISO 2768-mK-(E)`) et l'écriture de la propriété.

# Installation / Installation

**Current status:** [v5.1.0 available](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/releases/tag/v5.1.0). / Version publique disponible.

For detailed software configuration and troubleshooting, see [RTSS + HWiNFO64 setup / Configuration complète](RTSS-HWINFO-SETUP.md).

## Requirements / Prérequis

- Windows 11, RTSS 7.3.7 with OverlayEditor and HWiNFO64 running.
- Unispace Bold installed separately from its official source: https://typodermicfonts.com/public-domain/
- Original RTSS `sample.png` present in `Plugins\Client\Overlays`.
- [Validated V5.1 ZIP](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/releases/download/v5.1.0/Subaru-RTSS-Overlay-v5.1.0.zip) (see [validation](V5.1-VALIDATION.md)).

## Français

1. Fermer le jeu et décompresser toute l'archive locale.
2. Vérifier les prérequis, puis exécuter `INSTALLER-V5.1.cmd` en tant qu'administrateur si nécessaire.
3. Dans RTSS : Setup > Plugins > OverlayEditor.dll > Setup.
4. Layouts > Load : sélectionner `SpheralComa-MSI-V5.1-Compact-Dynamic.ovl` dans le dossier Overlays.
5. Ctrl+S, fermer l'éditeur, garder HWiNFO64 actif et tester en jeu.

Si RTSS est installé dans un dossier personnalisé, copier manuellement le fichier OVL du dossier Profil dans le dossier Overlays. Ne pas écraser un profil existant ni remplacer sample.png.

Pour revenir en arrière, copier le profil du dossier Secours dans Overlays sans écrasement, puis le charger dans OverlayEditor. Vérifier les capteurs après chaque changement de matériel. Un capteur absent ou non compatible doit être remappé, pas remplacé par une valeur inventée.

## English

1. Close the game and extract the entire local ZIP.
2. Check prerequisites and run `INSTALLER-V5.1.cmd` as administrator if required.
3. Open RTSS > Setup > Plugins > OverlayEditor.dll > Setup.
4. Layouts > Load: select `SpheralComa-MSI-V5.1-Compact-Dynamic.ovl`.
5. Press Ctrl+S, close the editor, keep HWiNFO64 running and test in-game.

For a custom RTSS installation, manually copy the OVL from Profil into the Overlays folder without overwriting existing profiles or sample.png. To roll back, copy the recovery OVL from Secours without overwriting existing files and load it in OverlayEditor.

The installer was reviewed statically; execution has not been independently tested in Windows. Hardware sensor mappings are specific to the reference configuration.

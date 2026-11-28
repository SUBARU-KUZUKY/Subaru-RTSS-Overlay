# RTSS + HWiNFO64 — Configuration complète / Full setup

**V5.1.0 Compact Dynamic — by Subaru-Kuzuky**  
Original design by [SpheralComa](https://github.com/SpheralComa441/RTSS-Overlay).

[Download / Télécharger V5.1.0](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/releases/tag/v5.1.0) · [Installation](INSTALLATION.md) · [Hardware check](HARDWARE-CHECK.md)

## Français

### 1 — Préparer les logiciels

- Installer RTSS 7.3.7 (version de référence), avec OverlayEditor.dll et HotkeyHandler.dll. RTSS est également fourni avec [MSI Afterburner](https://www.msi.com/Landing/afterburner).
- Installer [HWiNFO64](https://www.hwinfo.com/download/). Pour le hotspot RTX 50, vérifier que la lecture GPU Hot Spot Temperature est réellement disponible ; le guide amont recommande HWiNFO 8.52 ou plus récent.
- Installer Unispace Bold depuis [Typodermic Fonts](https://typodermicfonts.com/public-domain/).
- Décompresser le ZIP complet. Vérifier le SHA-256 si souhaité avec Get-FileHash dans PowerShell.

### 2 — HWiNFO64 : rendre les capteurs accessibles

1. Lancer HWiNFO64 en mode **Sensors-only**.
2. Ouvrir **Settings** (paramètres principaux, General/User Interface selon version).
3. Activer **Shared Memory Support** et valider.
4. Laisser la fenêtre Sensors active, éventuellement réduite dans la zone de notification. Ne pas fermer HWiNFO.
5. Lancer RTSS après activation.

La version gratuite 64 bits limite la mémoire partagée à 12 heures d'exécution. Si les données disparaissent après une longue session, réactiver la fonction dans HWiNFO selon les possibilités offertes par sa version. Ne pas contourner cette limite. [Comparaison des licences](https://www.hwinfo.com/licenses/).

### 3 — RTSS : afficher l'overlay

1. Exécuter INSTALLER-V5.1.cmd depuis l'archive décompressée (administrateur si nécessaire).
2. Ouvrir RTSS. Dans le profil Global ou celui du jeu, activer **Show On-Screen Display** et **On-Screen Display support** si proposé. Utiliser une détection d'application normale (Low pour commencer) ; ne pas forcer l'injection dans les jeux qui la bloquent.
3. **Setup > Plugins > OverlayEditor.dll** : cocher le plugin et ouvrir **Setup**.
4. **Layouts > Load** : choisir SpheralComa-MSI-V5.1-Compact-Dynamic.ovl.
5. Dans les paramètres maîtres du layout, vérifier la police Unispace Bold, hauteur 9 px, zoom 200 % (base de la V5.1), rendu Raster 3D si proposé. Ne pas remplacer sample.png fourni avec RTSS. Si l'affichage est coupé, ajuster zoom et position.
6. Sauvegarder, fermer l'éditeur et lancer le jeu.

Les menus peuvent varier selon la version. Aucun réglage de fréquence, tension, ventilateur ou performance n'est requis.

### 4 — AVG, 1 % Low et 0,1 % Low

Si les FPS instantanés fonctionnent mais pas les statistiques de benchmark :
1. Dans les paramètres généraux de RTSS, activer **Enable benchmark mode** si disponible.
2. **Setup > Plugins > HotkeyHandler.dll > Setup** : activer le plugin et assigner des raccourcis libres à Begin recording et End recording (ex. Ctrl+F11 et Ctrl+F12).
3. Fermer les paramètres et lancer l'enregistrement en jeu. Jouer 30 à 60 secondes pour obtenir un premier échantillon ; ce n'est pas une durée minimale imposée.
4. Arrêter puis recommencer pour une nouvelle mesure. Ne pas configurer les mêmes touches simultanément dans Afterburner et RTSS.

### 5 — Vérifier et adapter les capteurs

Avant toute modification : **Layouts > Save as** sous un nouveau nom. Dans OverlayEditor, ouvrir **Data sources > Edit** (Ctrl+D selon version). Sélectionner la source existante et vérifier le fournisseur, le capteur, l'instance et les unités. Les noms ci-dessous proviennent du fichier V5.1 validé, pas d'une détection générique.

| Source V5.1 | Fournisseur | Lecture ou règle |
| --- | --- | --- |
| CPU temp | HWiNFO | CPU Package, instance 0 |
| CPU watts | HWiNFO | CPU Package Power, instance 0 |
| GPU fan RPM | HWiNFO | Fan 2 (GPU), instance 0 |
| GPU hotspot | HWiNFO | GPU Hot Spot Temperature, instance 40 |
| RAM rate | HWiNFO | Memory Clock, instance 1, x2 si lecture en MHz |
| RAM CL / RCD / RP | HWiNFO | Tcas / Trcd / Trp, instance 1 |
| Core 0 à 19 usage | HWiNFO | Lectures P-core / E-core Usage, instance 0 |
| GPU1 clock, usage, power, VRAM | HAL | Vérifier que GPU1 désigne la bonne carte |
| GPU volts | HAL | GPU1 voltage, x/1000 si lecture en mV |
| RAM used | HAL | RAM usage, x/1024 si lecture en MB |
| GPU power percent | HAL | x*100/115, spécifique au MSI de référence |

Ne pas remplacer une source indisponible par zéro ou une lecture non équivalente. Sur AMD, les capteurs de température et de puissance peuvent avoir d'autres noms. Sur les PC hybrides, vérifier le GPU réellement utilisé par le jeu. Sur les autres machines, les titres CPU/GPU, les 20 cœurs et le plafond de puissance 115 W sont à adapter. La V5.1 comporte aussi des valeurs de capacité propres au profil : vérifier les libellés après changement de RAM ou GPU. Le détecteur matériel ne modifie pas ces éléments.

### 6 — Dépannage

| Symptôme | Contrôle |
| --- | --- |
| Aucun overlay | RTSS en cours, OSD activé pour le jeu, plugin activé, jeu compatible |
| FPS seuls, CPU/RAM manquants | Shared Memory Support, HWiNFO actif, bonnes instances |
| AVG/Low absents | Session benchmark réellement démarrée |
| Ventilateur immobile | Lecture RPM disponible, sample.png original, animation ; 0 RPM peut être réel |
| Température ou puissance aberrante | GPU actif, unités, source exacte, comparaison HWiNFO |
| Overlay tronqué | Zoom, résolution et position |
| Police ou jauges incorrectes | Unispace Bold et sample.png présents |

Pour restaurer, recharger le profil V5 de secours ou la copie personnelle. Ne pas écraser les fichiers déjà validés. Pour demander de l'aide, fournir les versions, la configuration et les sources concernées, sans données personnelles.

## English

### Setup

1. Install RTSS 7.3.7 including OverlayEditor and HotkeyHandler, HWiNFO64, and Unispace Bold using the links above. For RTX 50 hotspot reporting, check that HWiNFO exposes GPU Hot Spot Temperature.
2. Start HWiNFO in Sensors-only mode, enable Shared Memory Support in its main settings, and keep sensor monitoring running. The free 64-bit edition has a 12-hour shared-memory runtime limit.
3. Extract the complete v5.1.0 ZIP and run INSTALLER-V5.1.cmd (elevate only when necessary). Enable the OSD for the game in RTSS.
4. In RTSS > Setup > Plugins, enable OverlayEditor.dll and open Setup. Select Layouts > Load and the V5.1 Compact Dynamic OVL. Check Unispace Bold, 9 px font height, 200% initial zoom and Raster 3D where offered. Keep RTSS's original sample.png. Save, close the editor and test in-game.
5. For AVG, 1% and 0.1% low, enable benchmark mode where available, enable HotkeyHandler and assign unused Begin/End recording keys. Start recording in-game. Use one shortcut handler only.
6. Before editing, use Layouts > Save as. In Data sources > Edit verify provider, sensor, instance and units against live readings. The French table above documents the actual V5.1 bindings (including hotspot instance 40 and 115 W power scaling). Do not blindly reuse those values for different hardware. Missing sensors and different core counts require manual adaptation.
7. If the overlay is missing, check RTSS running, OSD and plugins. If only HWiNFO data is missing, check shared memory and sensor mappings. For missing benchmark statistics, start recording. For broken gauges, verify the stock texture and source values. Restore the original V5 recovery OVL if needed.

This guide is based on the validated archive and upstream documentation; menus and hardware readings must be confirmed on the actual Windows installation.

## References / Sources

- [Upstream installation guide](https://github.com/SpheralComa441/RTSS-Overlay/blob/main/docs/INSTALLATION.md)
- [HWiNFO licenses](https://www.hwinfo.com/licenses/)
- [HWiNFO official support discussion](https://www.hwinfo.com/forum/threads/i-cannot-see-hwinfo64-data-sources-in-rivaturner-overlayeditor-dll.10250/)
- [MSI benchmark and OSD guide](https://www.msi.com/blog/msi-afterburner-on-screen-display)
- [Local V5.1 validation](V5.1-VALIDATION.md)

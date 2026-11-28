# Hardware Check 0.1 — Preview

**by Subaru-Kuzuky** — read-only PowerShell tool for Windows.

## Français

Télécharger [Detect-Hardware.ps1](../tools/Detect-Hardware.ps1) depuis la branche develop (bouton Raw / Download raw file). Lire le script avant de l'exécuter. Dans PowerShell ouvert dans le dossier du fichier :

```powershell
powershell.exe -NoProfile -File .\Detect-Hardware.ps1
```

Si la politique PowerShell bloque le fichier téléchargé, vérifier sa provenance et le contenu, puis utiliser Propriétés > Débloquer si approprié. Ne pas modifier la stratégie d'exécution globale. Aucun droit administrateur n'est normalement nécessaire.

Pour générer un rapport à joindre à une issue après relecture :

```powershell
powershell.exe -NoProfile -File .\Detect-Hardware.ps1 -Json | Set-Content -Encoding UTF8 .\Hardware-Check.json
```

Le script lit le modèle PC, CPU (cœurs/threads), GPU et pilotes, modes d'affichage rapportés, RAM et vitesse configurée rapportée, Windows, présence/version/état RTSS et HWiNFO64, OverlayEditor, sample.png, profil V5.1 et police Unispace Bold.

REFERENCE_CANDIDATE signifie que les modèles de référence semblent correspondre, pas que les capteurs sont validés. MANUAL_MAPPING_REQUIRED indique qu'une adaptation ou une vérification est nécessaire. Les versions portables ou installations personnalisées non lancées peuvent ne pas être détectées. Les fréquences d'écran et mémoire proviennent de WMI/CIM et peuvent être incomplètes. Les GPU actifs en jeu, la VRAM réelle, le TGP, la topologie P/E, la mémoire partagée et les associations de capteurs ne sont pas validés par cet outil.

Aucun changement de registre, service, fichier OVL, overclock ou réglage logiciel. Aucun envoi de données automatique. Aucun numéro de série, nom du PC ou chemin personnel dans le rapport ; vérifier tout de même le contenu avant publication.

## English

Download the script from develop and run it with Windows PowerShell as shown above. It inventories hardware, reported display modes, software and dependencies without modifying the system. A reference candidate is not a compatibility guarantee. Portable/custom installations and unavailable CIM values may require manual checks. Shared memory, sensor bindings, exact GPU VRAM and power limits are not tested. Review the report before sharing.

## Validation status

Experimental code, not yet tested on Windows. Before merging: test on the reference MSI, a second PC, missing dependencies, multiple GPUs and portable HWiNFO. Confirm no unexpected writes and that JSON parses. No automatic remapping or new overlay release.

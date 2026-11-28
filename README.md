# Subaru-RTSS-Overlay

**Advanced animated hardware monitoring for RTSS + HWiNFO64**  
Customized by **Subaru-Kuzuky** · Original design by **SpheralComa**

[English](#english) · [Français](#français) · [Roadmap](ROADMAP.md) · [Changelog](CHANGELOG.md) · [V5.1 validation](docs/V5.1-VALIDATION.md) · [Installation](docs/INSTALLATION.md) · [Credits](CREDITS.md) · [Screenshots](screenshots/) · [Contributing](CONTRIBUTING.md)

![Status](https://img.shields.io/badge/status-in%20development-orange)
[![Latest release](https://img.shields.io/github/v/release/SUBARU-KUZUKY/Subaru-RTSS-Overlay)](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/SUBARU-KUZUKY/Subaru-RTSS-Overlay/total)](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/releases)
![Windows](https://img.shields.io/badge/Windows-11-0078D4)
![RTSS](https://img.shields.io/badge/RTSS-7.3.7-555555)
![HWiNFO](https://img.shields.io/badge/HWiNFO64-sensors-008080)

> **Stable release / Version stable:** v5.1.0 — published 2026-11-28. Tested by the maintainer in Generation Zero on the reference MSI laptop; other configurations are not yet validated.

[![Download latest version / Télécharger](https://img.shields.io/badge/Download-Latest%20Release-238636?style=for-the-badge&logo=github)](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/releases/latest)

[Download v5.1.0 ZIP](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/releases/download/v5.1.0/Subaru-RTSS-Overlay-v5.1.0.zip) · [SHA-256 checksums](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/releases/download/v5.1.0/SHA256SUMS-v5.1.0.txt) · [Installation guide](docs/INSTALLATION.md)

## Setup and hardware detection / Configuration et détection

[RTSS + HWiNFO64 setup guide](docs/RTSS-HWINFO-SETUP.md) · [Hardware Check 0.1 preview](docs/HARDWARE-CHECK.md)

The hardware check is experimental, read-only and not yet tested on Windows. It does not remap sensors or modify the stable overlay.

## In-game preview / Aperçu en jeu

[![V5.1 Compact Dynamic overlay in Generation Zero](screenshots/generation-zero-v5.1.jpg)](screenshots/generation-zero-v5.1.jpg)

*Generation Zero · V5.1 Compact Dynamic · 2560 × 1600 (in-game resolution) · Direct3D 11 · RTX 5070 Laptop · Core Ultra 7 255HX. Original design by [SpheralComa](https://github.com/SpheralComa441/RTSS-Overlay), customized by Subaru-Kuzuky.*

[More details / Plus de détails](screenshots/README.md)

## English

Subaru-RTSS-Overlay is an independent customization of [SpheralComa's RTSS Overlay](https://github.com/SpheralComa441/RTSS-Overlay), focused on compact, dynamic monitoring on modern gaming systems.

### V5.1 Compact Dynamic — local stable baseline

- FPS, average FPS, 1% low, 0.1% low and frametime
- CPU and GPU temperatures, clocks, power and utilization
- VRAM and RAM monitoring
- Individual readings for all 20 CPU cores (8 P-cores + 12 E-cores)
- Animated fan, circular gauges, dynamic graphs and color-coded thermal alerts
- Unispace Bold typography

### Reference configuration

| Component | Tested configuration |
| --- | --- |
| Laptop | MSI Crosshair 16 Max HX E2WGK |
| CPU | Intel Core Ultra 7 255HX |
| GPU | NVIDIA RTX 5070 Laptop, 8 GB, up to 115 W |
| RAM | 16 GB DDR5 (32 GB upgrade planned) |
| Display | 2560 × 1600, 240 Hz |
| OS | Windows 11 Pro |
| Software | RTSS 7.3.7 + HWiNFO64 |

Other systems may need sensor remapping; universal compatibility is not yet validated.

### Installation and releases

The [first public release](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/releases/tag/v5.1.0) is available. Download the ZIP above, extract it, and follow the installation guide. It includes the existing installer and V5 recovery profile. RTSS and HWiNFO64 will remain separate dependencies.

## Français

Subaru-RTSS-Overlay est une adaptation indépendante du [projet original de SpheralComa](https://github.com/SpheralComa441/RTSS-Overlay), conçue pour une surveillance matérielle compacte et dynamique en jeu.

### V5.1 Compact Dynamic — base stable locale

- FPS, moyenne, 1 % Low, 0,1 % Low et frametime
- Températures, fréquences, consommations et utilisation CPU/GPU
- Surveillance VRAM et RAM
- Affichage individuel des 20 cœurs CPU (8 P-Cores + 12 E-Cores)
- Ventilateur animé, jauges circulaires, graphiques et alertes thermiques colorées
- Police Unispace Bold

La configuration de référence est détaillée dans le tableau anglais. Cette version a été testée localement dans Generation Zero par le mainteneur. La compatibilité avec d'autres configurations n'est pas encore validée et peut nécessiter une réassociation des capteurs.

### Installation et téléchargements

La [première version publique](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/releases/tag/v5.1.0) est disponible. Téléchargez le ZIP ci-dessus, décompressez-le et suivez le [guide d'installation](docs/INSTALLATION.md). Il contient l'installateur existant et le profil de secours V5.

## Redistribution status / Droits de redistribution

Permission granted by SpheralComa441 to publish and maintain modified OVL files free of charge on GitHub, including future versions, with clear credit and a link to the original repository. [Author's confirmation](https://github.com/SpheralComa441/RTSS-Overlay/issues/1#issuecomment-7242857541). / Autorisation accordée sous ces conditions.

## Credits / Crédits

- **SpheralComa (SpheralComa441)** — [original overlay design / design original](https://github.com/SpheralComa441/RTSS-Overlay).
- **Subaru-Kuzuky** — customization, maintenance and local testing / adaptation, maintenance et tests locaux.
- **RTSS / OverlayEditor** — overlay rendering and animation / rendu et animations.
- **HWiNFO64** — hardware sensor data / données des capteurs.
- **Unispace Bold** — typography / typographie.

The original project and third-party assets retain their respective rights. This permission is not a general open-source license; third-party rights remain separate. This repository is not affiliated with the developers of RTSS or HWiNFO64.

Les droits des auteurs et des composants tiers restent réservés. L'autorisation ne constitue pas une licence open source générale.

## Contributing / Participer

Use [Issues](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/issues) for suggestions and compatibility feedback. Please include hardware models, software versions and relevant sensor details; remove personal information from logs and screenshots.

Utilisez les Issues pour les suggestions et retours de compatibilité. Indiquez le matériel, les versions logicielles et les capteurs concernés, sans informations personnelles.

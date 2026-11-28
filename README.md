# Subaru-RTSS-Overlay

**Advanced animated hardware monitoring for RTSS + HWiNFO64**  
Customized by **Subaru-Kuzuky** · Original design by **SpheralComa**

[English](#english) · [Français](#français) · [Roadmap](ROADMAP.md) · [Changelog](CHANGELOG.md) · [V5.1 validation](docs/V5.1-VALIDATION.md) · [Installation](docs/INSTALLATION.md) · [Credits](CREDITS.md) · [Screenshots](screenshots/)

![Status](https://img.shields.io/badge/status-in%20development-orange)
![Local version](https://img.shields.io/badge/local%20stable-V5.1-blue)
![Windows](https://img.shields.io/badge/Windows-11-0078D4)
![RTSS](https://img.shields.io/badge/RTSS-7.3.7-555555)
![HWiNFO](https://img.shields.io/badge/HWiNFO64-sensors-008080)

> **Publication status:** Documentation only for now. The V5.1 overlay has been tested locally in Generation Zero by its maintainer; downloadable derivative files are not yet available pending redistribution rights review.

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

No public overlay package is available yet. Future releases will include installation instructions, ZIP packages and recovery options, subject to rights clearance. RTSS and HWiNFO64 will remain separate dependencies.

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

Aucun pack OVL public n'est disponible actuellement. Les futures versions pourront inclure des archives ZIP, un guide, un installateur et une restauration, après clarification des droits de redistribution.

## Redistribution status / Droits de redistribution

Permission has been requested from the original author: [upstream issue #1](https://github.com/SpheralComa441/RTSS-Overlay/issues/1). Awaiting a response. / Autorisation demandée à l'auteur original, en attente de réponse.

## Credits / Crédits

- **SpheralComa (SpheralComa441)** — [original overlay design / design original](https://github.com/SpheralComa441/RTSS-Overlay).
- **Subaru-Kuzuky** — customization, maintenance and local testing / adaptation, maintenance et tests locaux.
- **RTSS / OverlayEditor** — overlay rendering and animation / rendu et animations.
- **HWiNFO64** — hardware sensor data / données des capteurs.
- **Unispace Bold** — typography / typographie.

The original project and third-party assets retain their respective rights. No license is asserted for the derivative overlay while redistribution permissions are being clarified. This repository is not affiliated with the developers of RTSS or HWiNFO64.

Les droits des auteurs et des composants tiers restent réservés. Aucune licence n'est attribuée à l'overlay dérivé tant que ses droits de redistribution ne sont pas clarifiés.

## Contributing / Participer

Use [Issues](https://github.com/SUBARU-KUZUKY/Subaru-RTSS-Overlay/issues) for suggestions and compatibility feedback. Please include hardware models, software versions and relevant sensor details; remove personal information from logs and screenshots.

Utilisez les Issues pour les suggestions et retours de compatibilité. Indiquez le matériel, les versions logicielles et les capteurs concernés, sans informations personnelles.

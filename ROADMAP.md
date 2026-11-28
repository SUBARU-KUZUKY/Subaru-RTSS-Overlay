# Roadmap / Feuille de route

This is a proposed plan, not a release schedule. / Ce plan est prévisionnel, sans calendrier imposé.

| Milestone | Goals / Objectifs | Status / État |
| --- | --- | --- |
| V5.1 Compact Dynamic | Preserve the locally validated baseline and original ZIP / Préserver la base validée et son ZIP original | Published as v5.1.0 / Publiée en v5.1.0 |
| V5.2 GitHub Edition | Bilingual docs, rights clearance, verified archive and release preparation / Documentation bilingue, droits, archive vérifiée et préparation de publication | Initial publication completed in v5.1.0; further repository improvements planned / Publication initiale réalisée, améliorations à venir |
| V5.3 Smart Installer | Detect RTSS, back up files, install and restore safely / Détection RTSS, sauvegarde, installation et restauration | Planned / Prévu |
| V5.4 Update Manager | Opt-in update check, verified downloads, rollback / Recherche de mises à jour, contrôle des téléchargements et retour arrière | Planned / Prévu |
| V5.5 Dynamic UI | Readability, animation and thermal alert refinements without feature loss / Lisibilité, animations et alertes sans perte de fonctions | Planned / Prévu |
| V6.0 Hardware Compatibility | Gradual testing across Intel, AMD and NVIDIA configurations / Tests progressifs sur différentes configurations Intel, AMD et NVIDIA | Planned / Prévu |

## Release gates / Conditions de publication

- Confirm redistribution rights for all included third-party content.
- Preserve the last validated archive unchanged and record its SHA-256.
- Compare OVL changes, dependencies and sensor mappings.
- Validate FPS statistics, temperatures, graphs, animations and all CPU readings in-game.
- Obtain maintainer approval before removing features or promoting a test build to stable.
- Publish versioned ZIPs, release notes and checksums after approval.

Les fichiers tiers ne seront pas redistribués sans droits confirmés. Toute nouvelle version doit partir de la dernière archive validée, être testée et conserver une possibilité de retour arrière. Aucun retrait de fonctionnalité sans accord du mainteneur.

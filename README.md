<h1 align="center">💪 Stats au max</h1>

<p align="center"><strong>Musculation, endurance et concentration pour GTA VI</strong></p>

<p align="center">
  <kbd>GTA VI 1.0.2.1</kbd> · <kbd>Mode Histoire</kbd> · <kbd>Windows</kbd> · <kbd>Vodka + VISE</kbd>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#statistiques-prises-en-charge">Statistiques</a> ·
  <a href="#vérification-et-dépannage">Dépannage</a> ·
  <a href="https://discord.gg/sWcw9Gtd36"><strong>Discord DucraDev</strong></a>
</p>

![Stats au max, musculation, endurance et concentration dans GTA VI](Visuel-Discord.png)

**Stats au max** augmente les attributs pris en charge et recharge la santé, l’endurance et la concentration du personnage que tu joues. Le script s’applique à **Jason** ou **Lucia** quand tu prends le contrôle de l’un d’eux. VISE le lance automatiquement en mode Histoire.

| 💪 Fitness | ⚡ Jauges | 🎯 Attributs |
| --- | --- | --- |
| Musculation, cardio et concentration au rang 4. | Santé et endurance rechargées régulièrement, ainsi que la capacité de concentration lorsqu’elle est active. | Ajuste les valeurs prises en charge pour la force, le corps à corps, le tir et le sang-froid. |

## Installation

> [!IMPORTANT]
> Installe le script dans **`scripts`**, à côté de `vodka.exe`. Utilise **GTA VI 1.0.2.1 en mode Histoire**, avec Vodka et VISE sur Windows.

1. Ferme complètement GTA VI.
2. Si VISE manque, installe son pack Windows dans le dossier de Vodka. Le module Luau `vise-luau.asi` doit être chargé. [Versions officielles de VISE](https://github.com/letilav0/VISE/releases)
3. Récupère [`StatsAuMax.luau`](StatsAuMax.luau) et copie-le dans le dossier `scripts`.
4. Relance GTA VI depuis Vodka et charge une partie en **mode Histoire**.

```text
D:\vodka\
├── vodka.exe
├── plugins\
│   └── vise-luau.asi
└── scripts\
    └── StatsAuMax.luau
```

`D:\vodka` est un exemple. Utilise le dossier dans lequel se trouve ton propre `vodka.exe`.

## Statistiques prises en charge

| Réglage | Effet en jeu |
| --- | --- |
| **Santé** | Recharge la jauge jusqu’au maximum courant tant que le personnage est en vie. |
| **Endurance** | Recharge la jauge et ajuste les attributs associés. |
| **Concentration** | Ajuste les attributs et recharge les capacités spéciales activées par le jeu. |
| **Musculation et cardio** | Règle la valeur de masse musculaire et porte les niveaux **Muscle**, **Cardio** et **Focus** au rang **4**. |
| **Force et combat** | Ajuste les attributs pris en charge du corps à corps, de la force, du tir et du sang-froid. |
| **Apnée** | Allonge la durée maximale sous l’eau. |

Le script remet les jauges en état à intervalles rapprochés. Il vérifie les attributs au changement de personnage, puis régulièrement. Les cibles internes varient selon l’attribut. Le jeu reste responsable de l’apparence du personnage et du fonctionnement de ses capacités en mission.

> [!NOTE]
> Le script agit sur le personnage joué. Passe sur l’autre protagoniste pour appliquer les réglages à son tour.

## Vérification et dépannage

Ouvre `vise.log` dans le dossier Vodka après avoir chargé une partie. Recherche d’abord **`Stats au max | script charge`**, puis une ligne qui contient le nom de Jason ou Lucia et les compteurs d’attributs et de niveaux Fitness.

| Symptôme | Vérification |
| --- | --- |
| Aucune ligne Stats au max | Vérifie le chargement de VISE, le chemin du fichier et l’extension `.luau`. |
| Le script est chargé mais l’autre personnage conserve ses stats | Prends le contrôle de ce personnage, hors écran de chargement, et laisse passer quelques secondes. |
| La jauge de concentration reste indisponible | La recharge s’applique quand la capacité spéciale est activée par le jeu. |
| Les valeurs changent de façon inattendue | Vérifie le build et teste avec les autres scripts qui modifient les mêmes attributs temporairement désactivés. |

Pour demander de l’aide, indique ton build de GTA VI, ta version de VISE, le personnage joué et les lignes pertinentes du journal. [Assistance sur le Discord DucraDev](https://discord.gg/sWcw9Gtd36)

## Mise à jour et désinstallation

- **Mise à jour** · Ferme GTA VI, remplace `scripts\StatsAuMax.luau`, puis relance le jeu.
- **Désinstallation** · Ferme GTA VI et retire `scripts\StatsAuMax.luau`. Le jeu reprend la gestion des jauges et conserve les valeurs de statistiques présentes dans ta sauvegarde. Garde une sauvegarde antérieure à l’installation si tu souhaites retrouver exactement tes anciennes valeurs.

## Crédits

**Ducratif** · Discord `ducratifoff` · [YouTube @DucraDev](https://www.youtube.com/@DucraDev)

Références pour les rangs et niveaux Fitness. [Max Fitness Stats de VIper Mods](https://github.com/viper-mods/mod-max-fitness-stats) · [VISE](https://github.com/letilav0/VISE)

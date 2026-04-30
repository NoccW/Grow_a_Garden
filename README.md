# Grow_a_Garden

This repository contains the source code and design guidelines for **Grow a Garden**, a Roblox idle/tycoon game inspired by the wildly popular farming game that broke concurrent‑user records in 2025.  Players will manage a small garden that generates income over time, harvest crops, unlock new seeds and upgrades, and interact with friends through co‑operative and competitive mechanics.

## Repository structure

The code is organised using [Rojo](https://github.com/rojo-rbx/rojo) conventions:

```
Grow_a_Garden/
│  AGENTS.md              – guidelines for agents working on this repo
│  README.md              – this overview document
│  default.project.json   – Rojo configuration mapping source folders to services
└─ src/
   ├─ ServerScriptService/
   │  └─ BaseIncomeService.lua  – server‑side income generation service
   ├─ ReplicatedStorage/
   │  └─ Remotes/              – remote events and functions (created at runtime)
   └─ StarterGui/
      └─ BaseIncomeUI.lua     – simple UI for the income MVP
```

## Getting started

1. **Clone the repository** and install [Rojo](https://github.com/rojo-rbx/rojo) if you haven’t already.
2. Open Roblox Studio and install the Rojo plugin.  Create a new place or open your existing place file.
3. Run `rojo serve` in this repository root.  The plugin should prompt you to connect to the running server and sync the code into your place.
4. Play your game in Roblox Studio.  You should see a small “Uncollected” counter in the top‑left corner that increases every five seconds.  Press the **Collect** button to bank the income into your leaderstats.

## Next steps

The current codebase implements only the most minimal slice of functionality: automatic income generation and collection.  Future milestones will introduce seeds, crop growth timers, rarity and mutations, stealing/defence mechanics, pets, shops and monetization hooks.  See **AGENTS.md** for detailed guidelines and the development workflow.

## Licence

This project is licensed under the MIT License.  See `LICENSE` for details.
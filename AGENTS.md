# Grow_a_Garden Agent Charter

## Project overview

This repository houses the code for a new Roblox game tentatively called **“Grow a Garden”**.  The goal of this project is to build an idle/tycoon experience where players can grow plants, harvest them for currency, upgrade their plots and equipment, and compete or cooperate with friends.  Our guiding principle is **profitability with sustainability**—we want to deliver highly monetizable features without undermining core gameplay or the player experience.

The original _Grow a Garden_ game, released on Roblox in March 2025, gave players an empty plot and a small amount of in‑game currency to buy carrot seeds.  Over time players harvested crops, earned currency to buy progressively exotic seeds, and even earned premium currency to speed up waits or steal other players’ crops.  According to published reports, the game is an idle farming experience where crops keep growing while players are offline and rare items are released weekly to boost retention【683754489559927†L187-L193】.  Premium currency (Robux) can be used to speed up waiting, gain perks, and steal others’ crops【683754489559927†L195-L197】.  Our project aims to develop a new game inspired by these mechanics, but with its own art, content and monetization strategy.

## First principle

**Maximize revenue while safeguarding gameplay integrity.**  Features should be assessed on their ability to drive retention, encourage social play, and generate developer‑product or subscription revenue.  Gameplay must remain fun and accessible for free players.  Avoid pay‑to‑win designs and large rewrites that disrupt existing systems.

## Hard rules

These rules must be followed by all agents working on this repository:

1. **Never trust the client for game‑critical data.**  All economic rewards, timers, crop growth, stealing success and other gameplay outcomes must be authoritatively decided by the server.  Clients may request actions (e.g. “harvest crop”, “collect income”) but must not send arbitrary values or determine results.  When adding new RemoteEvents or RemoteFunctions, always validate inputs on the server and enforce cooldowns to prevent abuse.

2. **Keep changes incremental and reviewable.**  Each pull request should implement a single cohesive slice of functionality (e.g. “base income prototype”, “add seed shop UI”).  Avoid bundling unrelated refactors or large rewrites.

3. **Do not edit core assets without explicit approval.**  The central place file (such as `Place1.rbxl`) and existing core gameplay scripts must not be modified unless the task explicitly requires it.  Focus on modular additions via ModuleScripts and new folders under `ServerScriptService`, `ReplicatedStorage` and `StarterGui`.

4. **No paid assets or external dependencies.**  Use only free assets provided by Roblox or created in‑house.  When adding models or audio, document their source and licence.  Do not import marketplace content that requires additional payment.

5. **Respect Roblox safety and monetization policies.**  All monetization features must comply with Roblox’s developer product and game pass guidelines.  Use developer products for consumable purchases (e.g. temporary boosts, currency packs) and game passes for permanent perks.  Do not enable gambling, real‑money item trading or other prohibited activities.

6. **Maintain support for private servers.**  Roblox Plus now offers unlimited private server access and revenue share for creators who keep players engaged for at least 60 minutes per month.  All new features should work in private servers and encourage players to invite friends.  Avoid features that require large public lobbies unless necessary for cross‑server events.

## Development workflow

The recommended workflow for this repository involves a team of cooperating agents, each specialising in a part of the development pipeline:

1. **Product agent** – evaluates feature ideas based on revenue potential, implementation cost, and impact on core gameplay.  Decides whether a feature should be built now, later or not at all.
2. **Architect agent** – decomposes approved features into technical tasks.  Defines ModuleScripts, RemoteEvents, data structures and server‑client boundaries.  Produces high‑level design documents.
3. **Implementer agent** – writes Luau code according to the architectural plan.  Works in small increments, adds comments, and writes minimal tests or debug output where appropriate.
4. **QA agent** – reviews code changes for regressions, performance issues and multiplayer safety.  Ensures that gameplay still functions and that new features do not introduce exploits.
5. **Security agent** – audits new features for client‑trust vulnerabilities, rate‑limiting issues and potential exploit vectors.  Confirms that all rewards and outcomes are calculated server‑side.

## Current strategic direction

The initial milestone for this project is to build an **Idle Base Income MVP**.  Each player will have a base “garden” that automatically generates income over time.  The minimal slice includes:

* Creating a server‑side data structure to store uncollected income per player.
* A timer on the server that increments the uncollected income every few seconds.
* A UI element on the client to display the current uncollected income.
* A `CollectIncome` RemoteEvent allowing the player to request collection; the server transfers the stored amount to the player’s currency and resets the uncollected income.

This MVP deliberately omits stealing, pets, shops, seeds, upgrades, monetization and other complex systems.  It provides a foundation to test server‑authoritative income generation and lays groundwork for later features such as seeds, growth timers, rare mutations, stealing/defending mechanics and monetization hooks.

Please keep this document up to date as the project evolves.  Future agents must always read and adhere to these guidelines before making changes.
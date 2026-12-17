# TSM Gear Set Protector

An early World of Warcraft addon project. The current code is only a development scaffold: it checks whether the public TSM addon API is available and does **not** protect items or intercept TSM actions.

## Project documentation

- [`AGENTS.md`](AGENTS.md) contains development guidance for AI contributors.
- [`REQUIREMENTS.md`](REQUIREMENTS.md) records the requested behavior, validation criteria, and decisions still needed.

## Verified development target

- WoW: Forever, installed at `D:\Battle.net\World of Warcraft\_forever_` (client version `1.60.1.71427`).
- Addon interface: `16001`, confirmed in the installed TSM manifest.
- TradeSkillMaster: `4.15.13`, installed in `Interface\AddOns\TradeSkillMaster`.
- IDE: IntelliJ IDEA is installed. Git is installed and initialized for this project.

These versions describe the machine when this scaffold was prepared. Recheck the client interface version after game updates by running `/dump select(4, GetBuildInfo())` in-game, and check TSM's `.toc` file if its version changes.

## IntelliJ setup

1. Open **Settings → Plugins → Marketplace**, search for **WoW Lua Language Server** (publisher: TradeSkillMaster), install it, and restart IntelliJ IDEA. The plugin supports IntelliJ IDEA 2025.2 and newer and bundles the language server and WoW API stubs, including WoW Forever support.
2. Open this project in IntelliJ IDEA. The root `.wowluarc.json` selects the `forever` API flavor.
3. Disable or configure other Lua language plugins (for example EmmyLua/EmmyLua2 or LuaLS) not to analyze this addon, so diagnostics and completions are not duplicated. If they cannot be scoped to this project, disable them in IntelliJ.

No standalone Lua interpreter is required to load the addon in WoW. The language server provides editor analysis; WoW itself runs the addon.

For future local tests, Python can run Lua 5.1 through the `lupa` package (`python -m pip install lupa`). The development machine has Python 3.13 and `lupa` 2.9; no automated project tests have been added yet. WoW-specific APIs must be provided by the game or mocked in local tests.

## Install and smoke-test

The addon source and `.toc` manifest are in `TSMGearSetProtector\`. Copy that folder to:

`D:\Battle.net\World of Warcraft\_forever_\Interface\AddOns\TSMGearSetProtector`

The destination did not exist when this project was prepared. If it already exists when you install, inspect it and back it up before replacing anything; do not overwrite unrelated addons. Restart the game after copying so the client discovers the new addon.

TSM is a required dependency in the manifest. If TSM is missing or disabled, WoW will not load this scaffold.

1. On the character-selection screen, ensure **TSM Gear Set Protector** is enabled, then log in.
2. Check for the addon's load message in chat.
3. Run `/tsmgsp`. The command reports whether `TSM_API.ToItemString` is available. Either result also explicitly says this scaffold protects no items/actions.
4. Open IntelliJ and confirm the language server recognizes WoW Lua files and the Forever API flavor.

This verifies loading and basic TSM API availability only. Do not rely on this addon to prevent selling, disenchanting, auctioning, or mailing gear.

## Intended feature scope and limitation

The requested feature scope is to identify gear from equipment-manager sets, currently equipped gear, and a user-maintained list, then address vendor sales, TSM disenchanting, auction posting, and mailing. None of those protections is implemented yet.

TSM's documented addon API exposes queries and other data functions; its public documentation does not describe a general action-veto hook for those workflows. Before implementing protection, verify which hooks the current TSM/game versions support. If an action cannot be safely blocked through a supported API, use an explicit warning/review workflow rather than claiming a hard block. Do not edit TSM's saved variables or assume its internal implementation is a stable integration point.

IDE-specific files are excluded from version control.
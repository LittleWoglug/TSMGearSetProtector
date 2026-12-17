# Project guidance for AI contributors

## Product and compatibility

- Treat WoW: Forever as the current target. Confirm the installed client build and addon interface before relying on version-specific behavior; the versions in `README.md` are a dated snapshot, not a promise of future compatibility.
- Write addon code compatible with WoW's Lua 5.1 environment. Do not rely on newer Lua syntax or standard-library functions without verifying they exist in the target client.
- Use the WoW Lua Language Server and its Forever flavor for editor feedback. Verify uncertain game APIs against the target client's API definitions or in-game behavior, not autocomplete alone.
- Treat TSM's published addon API as the supported integration surface. The published API does not document a general action-veto hook; do not infer that a query API, group, profile, or internal function can block an action.

## Safety and integration

- Read `REQUIREMENTS.md` before implementing behavior. Keep confirmed scope separate from unresolved decisions, and ask the user before making consequential product choices recorded there.
- Never claim an item or workflow is protected until the specific identification and action path is implemented and verified in the target game. Distinguish a hard block, a warning/review step, and an unsupported workflow in code and documentation.
- Prefer supported APIs and non-destructive warnings or review flows where safe blocking is not available. Do not modify TSM code, TSM saved variables, or other addon state as an integration shortcut.
- Preserve the user's game data and installed addons. Do not overwrite or delete an existing addon installation; inspect and back it up only with the user's direction.
- Respect WoW's addon restrictions, including secure-action and combat lockdown rules. Do not promise that arbitrary protected actions can be intercepted.

## Changes and verification

- Keep changes focused and follow the existing Lua and documentation style. Update `REQUIREMENTS.md` when scope or acceptance criteria change, and update `README.md` when setup or user-visible behavior changes.
- Add tests proportional to behavior. Test gear-source matching and negative cases; mock WoW APIs only for local logic tests, and separately document any in-game verification required for real TSM workflows.
- Report checks actually performed and any limitations. Do not present an untested stub, warning, or API-presence check as protection.
- Do not commit or push unless the user explicitly asks for it.

## Reference starting points

- WoW API definitions: [Gethe's WoW UI source, Forever branch](https://github.com/Gethe/wow-ui-source/tree/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated).
- TSM addon API: [TradeSkillMaster API documentation](https://tradeskillmaster.github.io/TradeSkillMaster/API.html).
- Blizzard addon policy: [UI Add-On Development Policy](https://us.forums.blizzard.com/en/wow/t/ui-add-on-development-policy/24534/1).

Check that references and APIs still apply to the currently installed Forever and TSM versions before implementation.
# TSM Gear Set Protector — requirements baseline

**Status:** Draft baseline for planning; no protection, group review, synchronization, import-string generation, or equipment-screen button is implemented. The current addon is a TSM API availability scaffold only.

## Purpose

Help prevent accidental handling of gear that the player has designated as important, especially gear associated with equipment sets, while using the selected TSM workflows. The addon must clearly distinguish verified prevention from warnings and unsupported workflows.

## Target and agreed scope

- **Game:** WoW: Forever. The project currently records client `1.60.1.71427` and interface `16001`; verify these against the installed client before release or API-specific work.
- **TSM:** The local baseline recorded in `README.md` is `4.15.13`. Verify the installed version and supported API before each integration effort.
- **Gear sources requested:** WoW equipment-manager sets, items currently equipped by the character, and a user-maintained manual list.
- **Workflows requested:** vendor sales, TSM disenchanting/destroying, auction posting, and mailing items.
- These are requested goals, not claims that the APIs currently support intercepting or blocking the workflows.

## Confirmed TSM group workflow

- The desired TSM layout is one gear group per character, combining items from all of that character's equipment-manager sets and the manual list.
- Currently equipped gear remains an overall requested protection source, but it is not an independent source for TSM group membership unless it also belongs to an equipment set or the manual list.
- The preferred workflow uses a separate addon-owned gear review screen, which may be opened by a **Review TSM Gear Group** button on the equipment-set screen if that integration is safe. `/tsmgsp` may remain an alternative entry point.
- The review screen should combine all of the current character's equipment sets with the manual list, allow the player to add and remove manual-list entries, and show each item's source. It must not edit Blizzard's equipment sets.
- Before any import is generated or supported group changes are applied, the player should be able to review the proposed additions, existing-group conflicts, and removals. Require confirmation before moving an item from another group or removing an item that no longer belongs to any set; do not silently overwrite memberships or remove items.
- An item shared by multiple characters does not need duplicate TSM group membership: membership in any one of the relevant characters' gear groups is sufficient for the intended matching. Do not treat the one-group limitation as a conflict solely because the item is shared. Before proposing removal, account for whether the item is still a source for another character.
- The goal is to keep group membership and its operations aligned, with addon-assisted setup only if TSM documents and supports the required integration. If that is unavailable, provide clear instructions for the player to configure and verify the operations manually in TSM. The player accepts a clearly disclosed warning/review fallback where hard blocking is not reliable.
- If supported automatic group updates are not feasible, offer generation of a TSM group import string as a fallback only after its format and behavior are verified. The player must be able to review and edit the gear list before generation, and importing must remain an explicit player-reviewed action in TSM. An import or group membership is not itself verified item protection.

Current feasibility evidence and safe verification steps are recorded in [`FEASIBILITY.md`](FEASIBILITY.md). These decisions describe the desired workflow, not implemented behavior.

## Functional requirements

1. The addon shall identify protected gear from each agreed source: all equipment-manager sets for the current character, currently equipped gear, and the manual list.
2. The addon shall combine or otherwise consistently apply all enabled sources and make the reason an item matched available on the gear review screen.
3. For each requested workflow, the implementation shall first establish a supported, version-appropriate integration point. It shall not rely on undocumented TSM internals or edits to TSM saved variables.
4. When a supported integration can reliably stop an operation, the addon may prevent the operation for a protected item and must leave unprotected items usable. This behavior must be verified in game for that workflow before being described as a hard block.
5. If reliable blocking is unavailable, the addon shall not claim the workflow is protected. The user accepts a clearly disclosed warning/review fallback where technically feasible; it must not be presented as a hard block.
6. If the addon cannot confidently determine an item's protection status, it shall not silently report the item as safe. The final behavior for an uncertain match must be decided before implementation.
7. The addon shall not alter TSM configuration, TSM saved variables, item data, or player gear as a side effect of identifying or warning about an item.
8. The review screen shall permit manual-list editing and player review of the proposed gear-group contents before any import string is generated or group change is confirmed.
9. Shared gear shall count as matched when it is represented in at least one relevant character gear group; synchronization review shall not require duplicate membership and shall not propose removal while another character source still includes the item.

## Quality and compatibility requirements

- Addon code must remain compatible with the target game's Lua 5.1 runtime and supported addon APIs.
- The editor configuration should continue to target WoW: Forever, and version-specific API assumptions must be checked against the installed client and TSM release.
- UI and action handling must obey Blizzard's addon and secure-action restrictions, including combat lockdown.
- Local tests may mock game APIs for deterministic matching logic, but they do not replace in-game verification of TSM and Blizzard workflow integration.
- Documentation and user-facing messages must state which sources and workflows are actually implemented and verified.

## Acceptance criteria

Before a feature can be called complete:

- Tests cover each gear source, overlapping sources, a non-protected item, and relevant identity/variation edge cases.
- Each requested action has an explicit status: verified hard block, warning/review only, or unsupported/not implemented.
- Any implemented action handling is exercised in the target WoW Forever client with the supported TSM version, covering both protected and unprotected items and confirming that normal unprotected operations still work.
- The addon does not report gear as protected for a workflow that was not tested, and its documentation describes remaining limitations and any user setup required.
- No TSM or player saved data is modified by the feature.

## Decisions to resolve before implementation

1. **Item matching:** Does protection apply to one physical item instance, every copy of a base item, or all copies matching item level/bonus/stat variants? How should upgrades and modified items behave?
2. **Equipment-set changes:** How should the addon detect set changes, and should an item remain protected when it is no longer equipped or assigned to a set (in addition to the agreed review-before-removal behavior for TSM group membership)?
3. **Manual list:** How will players add/remove entries, and what item identity/variation information should be retained?
4. **Action boundaries:** Does “vendor sales” mean TSM vendoring only or all vendor-selling paths? Which mailing and auction interfaces are in scope beyond TSM, if any?
5. **Unavailable integrations:** What should happen when TSM is absent/disabled or a workflow cannot be observed? The current manifest makes TSM a required dependency; decide whether that remains appropriate for the finished product.
6. **Configuration and feedback:** Where should source selections be configured, and how should warnings identify the matched item and the source that protects it?

Confirm the remaining choices with the user and establish current API support before committing to an implementation design.
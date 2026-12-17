# TSM Gear Set Protector — requirements baseline

**Status:** Draft baseline for planning; no protection behavior is implemented. The current addon is a TSM API availability scaffold only.

## Purpose

Help prevent accidental handling of gear that the player has designated as important, especially gear associated with equipment sets, while using the selected TSM workflows. The addon must clearly distinguish verified prevention from warnings and unsupported workflows.

## Target and agreed scope

- **Game:** WoW: Forever. The project currently records client `1.60.1.71427` and interface `16001`; verify these against the installed client before release or API-specific work.
- **TSM:** The local baseline recorded in `README.md` is `4.15.13`. Verify the installed version and supported API before each integration effort.
- **Gear sources requested:** WoW equipment-manager sets, items currently equipped by the character, and a user-maintained manual list.
- **Workflows requested:** vendor sales, TSM disenchanting/destroying, auction posting, and mailing items.
- These are requested goals, not claims that the APIs currently support intercepting or blocking the workflows.

## Functional requirements

1. The addon shall identify protected gear from each agreed source: selected equipment sets, currently equipped gear, and the manual list.
2. The addon shall combine or otherwise consistently apply all enabled sources and make the reason an item matched available to the player during review.
3. For each requested workflow, the implementation shall first establish a supported, version-appropriate integration point. It shall not rely on undocumented TSM internals or edits to TSM saved variables.
4. When a supported integration can reliably stop an operation, the addon may prevent the operation for a protected item and must leave unprotected items usable. This behavior must be verified in game for that workflow before being described as a hard block.
5. If reliable blocking is unavailable, the addon shall not claim the workflow is protected. A warning/review fallback may be implemented only with clear disclosure of its limitations and after the user confirms that fallback is acceptable.
6. If the addon cannot confidently determine an item's protection status, it shall not silently report the item as safe. The final behavior for an uncertain match must be decided before implementation.
7. The addon shall not alter TSM configuration, TSM saved variables, item data, or player gear as a side effect of identifying or warning about an item.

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

1. **Protection strength:** Is a clear warning/review flow acceptable where a reliable hard block is unavailable, or is hard blocking required (which may make some workflows out of scope)?
2. **Item matching:** Does protection apply to one physical item instance, every copy of a base item, or all copies matching item level/bonus/stat variants? How should upgrades and modified items behave?
3. **Equipment sets:** Which sets are selected, how are set changes detected, and should items remain protected when no longer equipped or assigned to a set?
4. **Manual list:** How will players add/remove entries, and what item identity/variation information should be retained?
5. **Action boundaries:** Does “vendor sales” mean TSM vendoring only or all vendor-selling paths? Which mailing and auction interfaces are in scope beyond TSM, if any?
6. **Unavailable integrations:** What should happen when TSM is absent/disabled or a workflow cannot be observed? The current manifest makes TSM a required dependency; decide whether that remains appropriate for the finished product.
7. **Configuration and feedback:** Where should source selections be configured, and how should warnings identify the matched item and the source that protects it?

Resolve these choices with the user and confirm current API support before committing to an implementation design.
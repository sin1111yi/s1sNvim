# Contributor Guide

## Repository layout

This repository contains s1sNvim, a modular Neovim 0.12+ configuration managed by lazy.nvim.

- `init.lua` loads options, lazy.nvim, keymaps, then autocommands, in that order.
- `lua/config/` contains editor settings, bootstrap logic, general mappings, autocommands, and the Treesitter language list.
- `lua/plugins/` contains plugin specifications, generally one file per plugin.
- `lua/plugins/custom/` contains shared helpers and centralized plugin mappings in `plugin-keymaps.lua`.
- `docs/trigger-help.nvim/` contains Markdown content displayed by trigger-help.

Read the implementation before relying on README details or old comments. For example, `.gitignore` excludes `lazy-lock.json`, and the current lazy.nvim development path is `~/Development`.

## Setup and everyday commands

Install Neovim 0.12+ and Git, and place this repository at Neovim's configuration directory (`%LOCALAPPDATA%/nvim` on Windows or `~/.config/nvim` on Linux).

- `nvim`: start the configuration; the first launch bootstraps lazy.nvim and may download plugins.
- `:Lazy`: inspect plugin status; `:Lazy sync` installs and updates plugins.
- `:Mason`: inspect language server installations. Lua formatting uses StyLua through conform.nvim; install the formatter separately if needed.
- `:checkhealth`: inspect runtime dependencies and plugin health.

The development configuration enables local copies of matching `sin1111yi` plugins under `~/Development`, with a GitHub fallback. Check which copy is loaded when investigating plugin behavior. Keep generated plugin installations, sessions, and the ignored lockfile out of commits.

## Code conventions and architecture

Follow surrounding Lua style: two-space indentation in plugin modules, single-quoted strings, local variables, and snake_case identifiers. Preserve existing formatting rather than reformatting unrelated code. Plugin files return lazy.nvim specification tables; put reusable mechanisms in `lua/plugins/custom/`.

Keep general non-Leader mappings in `lua/config/keymaps.lua` and shared plugin mappings in `lua/plugins/custom/plugin-keymaps.lua`; buffer-local tree mappings belong in the tree's attach callback. Give mappings descriptive labels.

Preserve these startup constraints:

- Set leaders and disable netrw before lazy.nvim setup.
- Keep wokamark and trigger-help available at startup; wokamark depends on trigger-help.
- Let wokamark decide whether the tree opens. Preserve captured startup facts because session restoration can clear the argument list.

## Validation

There is no automated test suite or build pipeline checked in. Validate affected behavior interactively and inspect `:messages` and relevant `:checkhealth` results. For startup changes, exercise bare `nvim`, `nvim <directory>`, and a marked workspace restore. For mappings, check the relevant which-key group and invoke the action. Confirm that closing an edit buffer preserves its split when changing buffer or tree behavior.

Run `git diff --check` before submitting. Update README or trigger-help content when documented behavior changes.

## Commits and pull requests

Follow the existing commit style, such as `feat(nvim): add ...`, `fix(nvim): preserve ...`, or `docs(nvim): clarify ...`. Keep changes focused. Pull requests should describe the trigger, resulting behavior, affected mappings or plugins, and validation performed. Include screenshots when a layout change benefits from visual review.

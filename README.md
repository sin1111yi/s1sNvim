# s1sNvim

**A lazy.nvim-powered Neovim configuration**
**基于 lazy.nvim 的 Neovim 配置**

Personal, modular Neovim config (formerly vim.pack — migrated to lazy.nvim in 2026-08, ADR-002). Built around folke-ecosystem plugins (which-key / snacks / trouble / bufferline) and echasnovski mini plugins, with wokamark owning the startup layout and trigger-help as the documentation browser.

个人模块化 Neovim 配置（原 vim.pack 管理，2026-08 迁移 lazy.nvim）。以 folke 系（which-key / snacks / trouble / bufferline）与 mini 系插件为核心，启动布局由 wokamark 统一管理，trigger-help 作为文档浏览器。

---

## Features / 特性

- **lazy.nvim** — modular plugins, lazy-loaded by event / key / cmd / ft (lazy-lock.json stays local)
- **Startup layout / 启动布局** — `nvim <dir>` opens the tree left (30 cols) + a No Name edit buffer; marked workspaces restore their wokamark session (tree + content); bare `nvim` shows no tree
- **wokamark integration / 集成 wokamark** — per-directory workspace session save & restore, auto-marked on quit (`<leader>qq`), tree open/close decisions owned by wokamark
- **trigger-help integration / 集成 trigger-help** — `<leader>xh` opens a help panel; wokamark registers its command cheatsheet automatically (bilingual)
- **Bilingual keymap help / 双语键位说明** — trigger-help panels render locale-aware docs (LC_ALL > LC_MESSAGES > LANG)
- **Leader = Space / 空格为 Leader** — `mapleader`/`maplocalleader` set before lazy bootstrap
- **Centered input / 居中输入** — Snacks handles input prompts; Noice displays the native `:` command line in the center
- **nvim-tree** — 30-col left tree, no netrw hijacking, hidden files shown (greyed via Comment), `q` in edit windows closes the BUFFER (split preserved)

---

## Structure / 目录结构

```
~/.config/nvim/
├── init.lua                    # options → lazy → autocmds; mappings on VeryLazy
├── lua/
│   ├── config/
│   │   ├── options.lua         # editor options + startup globals (leaders, netrw)
│   │   ├── lazy.lua            # lazy bootstrap + setup (dev mode for sin1111yi/*)
│   │   ├── keymaps.lua         # editor mappings, including window/settings groups
│   │   └── autocmds.lua        # general autocommands
│   └── plugins/                # one file per plugin (lazy specs)
│       ├── custom/keymaps/     # per-plugin keymap modules
│       ├── nvim-tree.lua       # tree + startup layout cooperation with wokamark
│       ├── wokamark.lua        # eager: wokamark (GitHub, dev-mode capable)
│       ├── trigger-help.lua    # eager: trigger-help docs (content md + height)
│       └── ...                 # 24 more specs
├── docs/adr/                   # architecture decision records (ADR-002 lazy migration)
├── lazy-lock.json              # local plugin versions (ignored by Git)
└── LICENSE                     # GPLv3
```

---

## Keymaps / 键位

Leader is `<Space>`. Groups:

| Group / 组 | Description / 说明 |
|------------|--------------------|
| `<leader>w` | window ops: split / quit / resize |
| `<leader>b` | buffer ops: next / prev / close / delete |
| `<leader>f` | find: files / buffers / grep |
| `<leader>e` | explorer: toggle tree / pick a directory / toggle hidden files |
| `<leader>q` | quit: save-all-and-quit (`<leader>qq`) |
| `<leader>r` | settings toggles: relative line / wrap / hlsearch / colorcolumn / spell / keyword |
| `<leader>x` | trouble: quickfix / loclist; trigger-help (`<leader>xh`); diagnostics |
| `<leader>u` | undo tree |
| `<leader>gd` | review all working tree changes against `HEAD` (Diffview) |
| `<leader>gq` | close Diffview |
| `<leader>t` | project terminals (terms.nvim) |
| surround | `(` + 5-piece surround set; `g` prefix reserved (never which-key) |
| `<leader>bn` / `<leader>bp` | next / previous buffer |
| `<leader>bc` | close current buffer (mirrors window `<leader>wc`) |
| `<leader>bf` | buffer picker |
| Tab / S-Tab | next / previous buffer |
| `q` (edit window) | close current BUFFER (window stays, shows next / No Name) |

Editor mappings live in `lua/config/keymaps.lua`. Plugin mappings live in `lua/plugins/custom/keymaps/`, one module per plugin. The directory's `init.lua` loads all global mappings after which-key starts; each module exposes `setup(wk)` and/or plugin mapping `opts`. Buffer-local tree and LSP mappings use the same `wk.add()` API in their attach callbacks. Unconfigured upstream defaults remain active.

Lua formatting follows `.stylua.toml`: two spaces, single quotes where possible, and a 120-column limit. `.editorconfig` applies matching Lua indentation. Use `stylua --check init.lua lua` to check formatting and `stylua init.lua lua` to apply it. LuaLS includes installed plugin API definitions when analyzing this configuration.

`<leader>gd` opens Diffview's repository-wide comparison against `HEAD`, including staged, unstaged, and untracked files. Use `<leader>gq` or `:DiffviewClose` to leave the review tab. Gitsigns continues to show inline changes in the current buffer.

## Verilog / SystemVerilog

Mason automatically installs `verible`, which supplies both `verible-verilog-ls`
and `verible-verilog-format`. Open `.v`/`.vh` (Verilog) or `.sv`/`.svh`
(SystemVerilog) files to attach the language server. Existing LSP mappings apply;
use `<leader>cf` to format through conform.nvim. Formatting also runs on save.
Inspect `:checkhealth vim.lsp` and `:ConformInfo` if either tool is unavailable.

For projects spanning multiple source files, place a `verible.filelist` at the
project root with one source path per line. Verible supplies syntax/style
diagnostics; use your HDL compiler or simulator for full semantic validation.
HDL Checker is excluded from Mason's automatic LSP activation to avoid running
both servers for the same files.

### Vivado XDC / Tcl

`.xdc` files are detected as Tcl. Mason installs `tclint` via its `tclsp`
server entry; the package supplies the language server and `tclfmt` formatter.
Tcl and SDC buffers use `tclfmt` through `<leader>cf` and on save. These tools
provide Tcl diagnostics and formatting, not Vivado-specific command completion
or validation of timing constraints and device pins; check those in Vivado.
Project-specific Tcl rules belong in `tclint.toml` or `.tclint`.

Configure nvim-tree's watcher exclusions in `lua/config/nvim-tree.lua` using
`watcher_ignore_dirs`. Add literal directory names, such as `.Xil` or `build`;
each entry matches that directory and its descendants at any depth, on Windows
and Unix. Defaults cover build output, dependency directories, tool caches,
Python environments, and Vivado's `.Xil`/`ip_user_files` directories. These
directories remain visible; use `:NvimTreeRefresh` to refresh their contents
manually. This list only controls filesystem watching, not tree visibility
or Git ignores.

## Project terminals / 项目终端

`terms.nvim` is installed from `sin1111yi/terms.nvim` through lazy.nvim;
configure its shell and window in `lua/plugins/terms.lua`, and its keys in
`lua/plugins/custom/keymaps/terms.lua`. Windows chooses pwsh, PowerShell,
then cmd; Linux/macOS uses an executable `$SHELL` or `/bin/sh`. Override
with a `shell` executable path or argument list.

按 Git 根目录隔离终端，非 Git 项目按工作目录隔离。新终端从创建时的工作目录启动；
已有进程保留自己的目录及输出。
打开、新建及切换终端后默认进入 Normal 模式，按 `i` 输入命令。

| Key / 快捷键 | Action / 操作 |
|--------------|---------------|
| `<leader>tt` | Show/hide / 显示或隐藏 |
| `<leader>ta` | New terminal / 新建 |
| `<leader>tn` / `<leader>tp` | Next / previous / 下一个、上一个 |
| `<leader>tl` | Snacks terminal picker / 选择与输出预览 |
| `<leader>tm` | Normal-mode manager / 类似 Wokamark 的终端管理器 |
| `tn` / `tp`（terminal Normal mode only / 仅终端普通模式） | Next / previous terminal / 下一个、上一个 |
| `Ctrl-H` (both modes) / `q` (Normal mode) | Hide terminal, keep processes / 隐藏终端，保留进程 |
| `jk` (Terminal mode) | Terminal Normal mode / 进入普通模式后使用 Leader |
| `Ctrl-U` / `Ctrl-D` (Normal mode) | Scroll terminal output / 滚动终端输出 |

NUI Popup manages one centered terminal, its separate title, optional backdrop,
and the manager. Only the selected shell is displayed. The panel defaults to
80% width and 65% height. `backdrop.enabled` / `blend` control its backdrop.
Ratios are fractions in `(0, 1]`. Picker keys:
Ctrl-A new, Ctrl-R rename, Ctrl-X terminate with confirmation, Ctrl-S restart.
Shell exit retains output; Neovim exit automatically stops terminals in every project, including hidden ones.

管理器按 Wokamark 的交互统一：`j/k` 选择，Enter 打开，`a` 新建、`r` 改名、`i` 详情、`d` 关闭。
终止确认显示目标终端，`y/Enter` 确认结束进程，`n/Esc` 取消；结果在列表内显示。
`q/Esc` 返回，保留终端进程。搜索 Picker 的终止操作也使用同一确认界面。
终端 Normal 模式通过 `tn` / `tp` 切换；无 `tx` / `xx` 绑定，也没有独立的终止 Ex 命令。
退出 Neovim 自动清理所有项目的终端进程，包括隐藏的终端；管理器保留 `d` 终止操作。

默认居中宽 80%、高 65%，比例和遮罩可配置。Picker 支持过滤、最近输出预览、
新建、改名、确认终止及重启；进程状态不跨 Neovim 重启保留。
多个终端共用一个 NUI 显示窗口，后台进程保持隐藏；`<leader>tt` 只负责显隐。
标题由上方的独立 NUI 单行浮窗显示，随终端一起调整和清理；终端底部不显示提示。
`:TriggerHelp terms` 查看操作说明；更多配置和 API 见
[terms.nvim README](https://github.com/sin1111yi/terms.nvim#readme)。

---

## Startup behavior / 启动行为

```
nvim <new dir>      → tree (left, 30 cols) + No Name edit buffer
nvim <marked path>  → wokamark restores the workspace session (tree + content)
bare nvim           → no tree; wokamark restores its own layout if matched
edit window q       → closes the buffer, split preserved
```

The tree never decides for itself: wokamark owns `should_open_tree()` (uses `g:startup_argc` captured at VimEnter — a session restore runs `%argdel`, so live argc is unreliable).

`<leader>ed` searches the current project and home directory, then changes both the working directory and tree root. It uses `fd` when available and Neovim's directory scanner otherwise.

`<leader>ed` 搜索当前项目及主目录；选中后同时切换工作目录和文件树根目录。优先使用 `fd`，未安装时使用 Neovim 内置目录扫描。

Snacks owns centered input prompts (such as LSP rename); Dressing only handles selection menus. Noice centers the native `:` command line. `<leader>xu` runs Git directly in a terminal and reports success or failure, including when the config path contains spaces.

Snacks 负责居中的输入弹窗（如 LSP 重命名），Dressing 仅负责选择菜单；Noice 将原生 `:` 命令行居中。`<leader>xu` 在终端中直接运行 Git 并报告结果，支持含空格的配置路径。

Centered input entry points / 居中输入入口：

| Entry / 入口 | Input / 输入内容 |
|-------------|------------------|
| `:` | Ex commands, arguments and paths; automatic completion / 命令、参数和路径，自动补全 |
| `/`, `?` | Forward/backward search / 正向、反向搜索 |
| `<leader>cr`, `grn` | LSP symbol rename / LSP 符号重命名 |
| `<leader>cS` | Workspace symbol query / 工作区符号查询 |
| nvim-tree `a`, `r` | Create or rename files/directories; Tab completes paths / 新建、重命名文件或目录，Tab 补全路径 |
| `<leader>xm`, then `r` | Rename a workspace alias / 修改工作区别名 |
| `:Lazy profile`, then `<C-f>` | Profile time threshold / 性能分析耗时阈值 |

Use Tab / Shift-Tab to select command completions. Free-text prompts such as a new symbol name do not supply command candidates. Workspace restoration targets ordinary editing splits; stale Lazy popups and backdrops are closed without deleting editing buffers.

Command-line paths use Neovim's native candidates and replacement span, including Windows paths and escaped spaces; cmp-path remains available for editing buffers.

命令行路径补全采用 Neovim 原生候选和替换范围，支持 Windows 路径及转义空格；编辑缓冲区继续使用 cmp-path。

命令候选使用 Tab / Shift-Tab 选择；新符号名称等自由文本输入不会提供命令候选。工作区会话恢复使用普通编辑分屏；残留的 Lazy 浮窗和遮罩会被清理，编辑缓冲区保留。

---

## Requirements / 依赖

- Neovim **0.12+** (built-in `vim.pack` era fully retired; netrw disabled at startup)
- Git; `rg` (ripgrep) for project text search; optional `fd` for faster directory search
- lazy.nvim (bootstrapped on first run)
- Optional local plugin copies: `~/Development/{wokamark,trigger-help}.nvim` (otherwise installed from GitHub)

New dependencies (`noice.nvim`, `nui.nvim`, `cmp_luasnip`, and `cmp-cmdline`) are declared in the plugin specs. Restart Neovim to let lazy.nvim install missing plugins automatically, or use `:Lazy install` to retry; no manual plugin checkout is needed.

新增依赖（`noice.nvim`、`nui.nvim`、`cmp_luasnip`、`cmp-cmdline`）均通过插件配置声明。重启 Neovim 后由 lazy.nvim 自动安装缺失插件；也可通过 `:Lazy install` 重试，无需手动拉取插件。

---

## Plugins / 插件清单

lazy.nvim spec per plugin under `lua/plugins/`:
which-key · bufferline · snacks · noice (+ nui) · trouble · terms.nvim · Diffview (+ plenary) · flash · nvim-tree · lualine · catppuccin · treesitter · mason · lspconfig (nvim-lspconfig) · cmp (+ LuaSnip, cmp_luasnip, cmp-buffer/path/cmdline/nvim-lsp) · conform · gitsigns · comment · dressing · devicons · illuminate · mini.icons · mini.pairs · mini.surround · wokamark.nvim · trigger-help.nvim · + lazy itself

## Related / 相关仓库

- [wokamark.nvim](https://github.com/sin1111yi/wokamark.nvim) — workspace session manager (GPLv3)
- [trigger-help.nvim](https://github.com/sin1111yi/trigger-help.nvim) — help panel + register_doc API (GPLv3)

---

## License / 许可证

GPLv3 — see [LICENSE](LICENSE).

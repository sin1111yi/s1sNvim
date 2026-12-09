# terms.nvim 终端

所有终端快捷键配置在 `lua/plugins/custom/keymaps/terms.lua`：`opts.keys.n` 为 Normal 模式，`opts.keys.t` 为终端输入模式。`hide/next/prev/scroll_up/scroll_down` 和 `t.hide/normal` 支持单个按键、按键列表或 `false`（禁用）；未指定的操作保留插件默认键。`setup(wk)` 注册 Leader 快捷键，下表为本仓库绑定。

每个项目分别管理终端。Git 根目录作为项目边界；非 Git 目录使用当前工作目录。
新建终端从当前工作目录启动。隐藏、切换后保留进程、目录及输出。

| 快捷键 | 功能 |
|--------|------|
| `<leader>tt` | 显示／隐藏，无终端时新建 |
| `<leader>ta` | 新建终端 |
| `<leader>tn` / `<leader>tp` | 下一个／上一个 |
| `<leader>tl` | 终端 Picker |
| `<leader>tm` | 普通模式终端管理器 |
| `tn` / `tp`（仅终端 Normal 模式） | 下一个／上一个终端 |
| `Ctrl-H`（两种模式） | 隐藏终端，进程继续运行 |
| `jk`（终端输入模式） | 切换到 Normal 模式 |
| `q`（终端 Normal 模式） | 隐藏终端 |
| `Ctrl-U` / `Ctrl-D`（终端 Normal 模式） | 向上／向下滚动输出 |

打开、新建及切换终端后默认处于 Normal 模式，按 `i` 开始输入命令。
Leader 在 Normal 模式使用，不拦截命令中的空格。
用 `<leader>ta` 创建多个终端，`<leader>tt` 只负责显隐已有终端。
每次只显示一个 NUI 终端浮窗，其他进程保持隐藏；Normal 模式用 `tn` / `tp` 切换。
标题使用独立 NUI 单行浮窗，随终端一起切换、缩放及隐藏。
终端底部不显示快捷键提示；标题浮窗不接收输入焦点。
Picker：输入名称、编号或目录过滤，Enter 打开，Esc 取消；Ctrl-A 新建、
Ctrl-R 重命名、Ctrl-X 确认终止、Ctrl-S 重启已退出的终端。
预览显示最近输出；目录列表示启动目录。

管理器与 Wokamark 类似：`j/k` 或方向键选择，Enter 打开，`a` 新建、`r` 改名、
`i` 详情、`d` 关闭终端、`s` 重启已退出终端、`q/Esc` 返回。
终止确认会显示目标编号、名称及“结束进程”的提示；按 `y` 或 Enter 确认，
`n` 或 Esc 取消。确认后列表更新并显示结果；取消保留进程，回到列表。
不绑定 `tx` / `xx`，没有独立的终止 Ex 命令。
管理器使用 `d` 关闭，Picker 的 Ctrl-X 也可进入同一个确认界面。

`:Terms rename` 修改名称，`:Terms restart` 重启已退出的终端。
Shell 自行退出后保留输出，不自动重启。
真正退出 Neovim 时自动终止所有项目的终端进程，包括隐藏的终端；退出因未保存文件或写入失败而取消时保留进程。调整窗口尺寸保持输入模式。

配置：`lua/plugins/terms.lua`。`window.width` / `height` 为 0～1 比例，
默认 80% / 65%；终端、独立标题、遮罩和管理器均由 NUI Popup 管理。
`backdrop.enabled` 控制遮罩，`blend` 为透明度（0 不透明，100 透明）。
Shell 默认按操作系统检测，允许通过 `shell = { 'pwsh.exe', '-NoLogo' }` 覆盖。

`terms.lua` 的 `opts.manager.keys` 配置管理器按键，`opts.picker_keys` 配置 Snacks Picker 的操作键；支持按键、列表或 `false`。管理器提示随配置更新，重新打开界面应用新绑定。
`:checkhealth terms` 检查 shell、NUI、Picker 和配置。

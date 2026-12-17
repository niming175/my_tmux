# myTmux

个人 tmux 配置，提供窗格与窗口快捷键、悬浮抽屉、状态栏、输入法提示，以及插件支持。
配置以 `tmux.conf` 为入口；`tmux/` 对应 `~/.tmux`，保存脚本、插件和会话数据。

## 功能

- **窗格与窗口**：沿用当前目录创建窗格或窗口；方向键切换窗格，支持快速调整大小和缩放。
- **悬浮抽屉**：按 `Prefix + u` 打开独立的弹窗会话，不占用当前窗格布局。
- **状态栏**：显示系统图标、日期时间、天气和 Squirrel/Rime 输入状态。
- **会话恢复**：通过 tmux-resurrect 保存与恢复会话；使用 TPM 管理插件。
- **复制体验**：使用 vi 复制模式，在 macOS 上将选中文本复制到系统剪贴板。

## 目录结构

```text
tmux.conf                  tmux 主配置
tmux/scripts/              抽屉切换、输入法状态脚本
tmux/tpm/                  随仓库提供的 TPM 插件管理工具
tmux/plugins/              TPM 下载的其他插件（已加入 .gitignore）
tmux/resurrect/            会话快照（已加入 .gitignore）
```

## 安装

这个配置会覆盖你已有的配置，注意备份

```sh
ln -s "$HOME/myTmux/tmux.conf" "$HOME/.tmux.conf"
ln -s "$HOME/myTmux/tmux" "$HOME/.tmux"
```

- 首次启动 `tmux` 后，按 `Prefix + I` 会安装安装 `tmux.conf` 中已声明的插件；
- 新增插件后，再按一次 `Prefix + I`。
- 默认 `Prefix` 是 `Ctrl+b`。

>现有配置的输入法检测和剪贴板复制依赖 macOS 的
`defaults`、`pbcopy`；Squirrel/Rime 未安装时，输入法提示会显示英文状态。

## 快捷键

| 快捷键 | 作用 |
| --- | --- |
| `Prefix + r` | 重新加载 `~/.tmux.conf` |
| `Prefix + "` / `Prefix + %` | 在当前目录上下 / 左右分屏 |
| `Prefix + c` | 在当前目录新建窗口 |
| `Prefix + 方向键` | 切换窗格，到边缘时不循环 |
| `Prefix + H/J/K/L` | 向左 / 下 / 上 / 右调整窗格，每次 3 格 |
| `Prefix + Ctrl+h/j/k/l` | 向左 / 下 / 上 / 右微调窗格 |
| `Prefix + z` | 缩放或还原窗格；还原时切换焦点 |
| `Prefix + u` | 打开或收起悬浮抽屉 |
| 抽屉内 `Prefix + 数字` | 收起抽屉并切换外层窗口 |
| `Prefix + 【` | 进入复制模式；在 vi 复制模式中按 `y` 复制 |

## 自定义修改

直接编辑 `~/myTmux/tmux.conf`：可调整快捷键、配色、天气位置（`@tmux-weather-location`）
和插件列表（`@plugin`）。编辑后在 tmux 内按 `Prefix + r` 重新加载；新增插件后再按
`Prefix + I` 安装。脚本行为位于 `~/myTmux/tmux/scripts/`：`drawer_select.sh` 负责
抽屉窗口切换，`rime_status.sh` 负责输入法提示。修改后可用以下命令检查语法：

```sh
sh -n ~/myTmux/tmux/scripts/drawer_select.sh
bash -n ~/myTmux/tmux/scripts/rime_status.sh
```

# Repository Guidelines（仓库贡献指南）

## 项目结构

`tmux.conf` 是主配置文件，集中定义快捷键、窗格外观、状态栏、插件和悬浮抽屉。
`tmux/scripts/` 存放配置调用的辅助脚本：`drawer_select.sh` 负责从抽屉切换外层窗口，
`rime_status.sh` 负责在状态栏显示输入法状态。仓库目前没有测试或资源目录。

## 开发与验证命令

本项目没有构建流程或包管理器。在已有的 tmux 会话中加载当前配置：

```sh
tmux source-file ./tmux.conf
```

提交修改前，检查两个脚本的语法：

```sh
sh -n tmux/scripts/drawer_select.sh
bash -n tmux/scripts/rime_status.sh
```

修改快捷键或状态栏后，应在 tmux 中手动验证。配置中的辅助脚本和插件路径指向
`~/.tmux`，它应链接到本仓库的 `tmux/`。

## 编码风格与命名

按用途组织 tmux 设置，并为不易理解的快捷键添加简短注释。Shell 条件分支使用
四空格缩进，变量展开加引号；脚本名采用小写 `snake_case`。保留现有解释器声明：
`drawer_select.sh` 使用 POSIX `sh`，`rime_status.sh` 使用 Bash。
仓库目前没有配置格式化工具或代码检查工具。

## 测试要求

仓库目前没有自动化测试框架或覆盖率要求。运行上述语法检查，并在临时 tmux
会话中手动测试受影响的功能。修改输入法状态显示时，如已安装 Squirrel，
分别检查中文和英文输入状态。

## 提交与合并请求

仓库目前没有提交记录，因此尚无既定的提交信息格式。建议使用简短、明确的动词
描述变更，例如 `修复抽屉窗口切换`。合并请求应说明受影响的快捷键或状态栏元素、
列出验证结果；界面外观有变化时附上截图。

## 平台与配置提示

部分配置依赖 macOS 命令（`defaults`、`pbcopy`）、Squirrel/Rime 和 tmux 插件。
如需兼容其他平台，请在变更说明中列出相关依赖和行为差异。

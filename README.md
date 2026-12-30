# Hammerspoon Config

用键盘管理 macOS 窗口。单屏支持分屏、居中和自动排列，一横一竖两块屏幕还可以作为一个桌面使用。

## 安装

安装 [Hammerspoon](https://www.hammerspoon.org/)，在 macOS 的「隐私与安全性 → 辅助功能」中允许它控制窗口。

如果已有 `~/.hammerspoon`，先备份或移走原配置。下面的命令适用于该目录尚不存在的情况。

```sh
git clone https://github.com/ourongxing/hammerspoon-config.git ~/.hammerspoon
```

打开 Hammerspoon，或从菜单栏选择 **Reload Config**。按 `⌥ F` 检查当前窗口能否铺满屏幕。窗口管理可以单独使用。若曾把 Hammerspoon 设为默认浏览器，请先在系统设置中改回常用浏览器。

## 常用快捷键

| 快捷键 | 功能 |
| --- | --- |
| `⌥ H / J / K / L` | 向左、下、上、右排列窗口 |
| `⌥ F` | 铺满当前显示器 |
| `⌥ C` / `⌥ ⇧ C` | 保持大小居中 / 调整为屏幕宽度的 60%、高度的 80% 并居中 |
| `⌥ M` / `⌥ ⇧ M` | 自动排列前两个窗口 / 交换优先位置 |
| `⌥ ⇧ ← / →` | 切换桌面 |
| `⌥ Z` / `⌥ ⇧ Z` | 撤销 / 重做窗口操作 |
| `⌥ Return` | 用默认应用打开剪贴板中的链接，普通文本会通过默认浏览器发送给 Google 搜索 |

[窗口布局说明](modules/window/README.md) 包含多屏规则和更多快捷键。所有绑定见 [modules/hotkey.lua](modules/hotkey.lua)，其中 `⌥ ⇧ Q` 和 `⌥ ⇧ W` 会在 10 秒后退出应用或关闭窗口，`⌥ ⇧ R` 会强制重启当前应用。

## 本机设置

按需创建 `~/.hammerspoon/local.lua`，只保留需要的行，修改后选择 **Reload Config**。Git 会忽略这个文件。

```lua
V.UnifiedDisplayIsolatedScreens = { "示例显示器" }
V.KeepAliveVolumes = { "/Volumes/Example" }
V.KarabinerDir = os.getenv("HOME") .. "/karabiner-config"
```

- **显示器**　填入要从统一桌面排除的屏幕名称或 ID。默认不排除任何屏幕。
- **磁盘防休眠**　默认关闭。填入可写卷的完整挂载路径，挂载后每 30 秒在后台更新卷根目录下的 `.keepalive`，卸载后停止。移除配置并重载即可关闭。
- **Karabiner**　默认收到 `hammerspoon://reload` 时只重载 Hammerspoon。先按 [karabiner-config](https://github.com/ourongxing/karabiner-config) 的说明安装依赖并预览规则，再把 `V.KarabinerDir` 设为该仓库的绝对路径。`Caps + R` 会在这个目录运行 `bun run build`，等命令结束后再重载 Hammerspoon。生成失败时可在 Hammerspoon Console 查看错误。

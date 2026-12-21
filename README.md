# Cabbird (RarityScan 精简版)

基于上游 [`CabbirdAP/Cabbird`](https://github.com/CabbirdAP/Cabbird) 的精简 Fork，仅保留 **稀有度扫描（RarityScan）** 内建插件，移除其余内建插件及配套自动化脚本。

## ⚠️ 免责声明

> [!WARNING]
> 本项目面向研究与诊断用途，并非游戏官方支持的产品，使用风险自负，并请遵守所在地区的法律法规与游戏的用户协议。

## 🧾 开源许可

本项目沿用上游的 [**GNU Affero General Public License v3.0（AGPL-3.0-only）**](LICENSE)，第三方组件及其各自的许可证见 [`NOTICE`](NOTICE) 与 `third_party/licenses/`。

## 🔌 内建插件

本精简版仅包含以下内建插件（默认关闭，在游戏内按 `Insert` 打开 **插件 > 已安装** 启用）：

| 插件 | 插件 ID | 作用 |
| --- | --- | --- |
| **稀有度扫描** | `carolbicsi.rarity-scan` | 全地图稀有奇波扫描、分组巡回、去重与符合条件目标捕捉 |

详细说明见 [`plugins/RarityScan/README.md`](plugins/RarityScan/README.md) 与 [内建插件说明](docs/user-guide/built-in-plugins.md)。

## 🚀 快速上手

1. 下载并完整解压运行包（或通过 GitHub Actions `windows` 工作流获取 `cabbird-runtime-windows-x64`）。
2. 以管理员权限运行 `CabbirdLauncher.exe`，确认启动器目录与游戏目录指向正确。
3. 点击 **启动并附加** 进入游戏，按 `Insert` 打开管理界面，在 **插件 > 已安装** 中启用 **稀有度扫描（Rarity Scan）**。
4. 按 `Delete` 可隐藏或恢复界面。

### 从源码构建

需要 Windows x64、Visual Studio 2022 C++ 工具链和 CMake 3.22+：

```powershell
.\build.cmd
```

运行包将输出到 `.build\windows-vs2022\game-package\`，其中 `Cabbird\plugins\` 仅包含 `RarityScan`。

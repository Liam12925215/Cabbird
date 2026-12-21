# 内建插件

本精简版仅保留 **稀有度扫描（RarityScan）** 一个内建插件，默认停用。在游戏内按 `Insert` 打开插件管理器并加载启用；停用或卸载请通过插件管理器操作。

| 插件 | 插件 ID | 作者 | 功能 |
| --- | --- | --- | --- |
| 稀有度扫描（Rarity Scan） | `carolbicsi.rarity-scan` | CarolBicsi | 全地图稀有奇波扫描、分组巡回、去重与符合条件目标捕捉 |

## 配置与数据路径

- 插件管理器加载开关：`Cabbird/config/plugin-enablement.json`
- 插件配置目录：`Cabbird/config/plugins/carolbicsi.rarity-scan/`
- 扫描结果缓存：`Cabbird/state/plugins/carolbicsi.rarity-scan/rarity-scan-cache.json`

## 使用说明

完整用法（全图分组巡回、夜间补漏、稀有度筛选、去重、传送与捕捉状态机说明）请参阅 [`plugins/RarityScan/README.md`](../../plugins/RarityScan/README.md)。

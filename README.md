# 《迈阿密热线2：空号》完整简体中文汉化 MOD (v1.0)
# Hotline Miami 2: Wrong Number — Full Simplified Chinese Localization Mod

> **100% 独立原创重译 · 全界面 + 全剧情 + 29 条成就达成要求 · 49 套 SIL OFL 开源锐利像素字库 · 纯 `.patchwad` 兼容 Steam 最新版与成就**

## 📦 下载与发布页 / Download & Community Links

- 👉 **GitHub Releases（免登录直链，3.76 MB）**：[下载 `HotlineMiami2_FullCN_v1.0.zip`](https://github.com/LnGXi/HotlineMiami2-Full-Chinese/releases/latest)
- 👉 **Nexus Mods 官方发布页（Mod #25）**：[Full Simplified Chinese Localization on Nexus Mods](https://www.nexusmods.com/hotlinemiami2wrongnumber/mods/25)
- 👉 **Steam 社区指南（安装教程与讨论）**：[《迈阿密热线2：空号》完整简体中文汉化 MOD v1.0](https://steamcommunity.com/sharedfiles/filedetails/?id=3850617016)

---

## ✨ 补丁特色 / Features

- **全文本 100% 独立原创重译（3,247 / 3,247 条）**
  - 从原版 `Assets/hlm2_localization.bin` 英文/日文表从零独立重译，绝不搬运第三方旧补丁译文。
  - 完整覆盖：启动自动保存画面（`GL/splash_en.png`）、开场内容警告、主菜单、画面/音频/操作选项、自定义键位、VHS 暂停菜单、录像带选关与幕/场次信息、分数结算、排行榜、面具/流派/武器解锁、街道与城市地名、局内操作教程以及全部主线剧情对话。
- **49 套核心开源锐利像素中文字库（100% SIL OFL 1.1）**
  - 逐像素保留原版全部英文、数字、连击倍率、评级字母及按键提示符号（`[WASD]`、`[LMB]`、`[R]` 等）。
  - 小字与对话采用 **1-bit 纯像素点阵**（`Sarasa Fixed SC SemiBold`），彻底杜绝游戏 4 向黑描边导致的糊字；菜单/选项/结算/标题搭配边缘锐化的 `Noto Sans SC` 斜体粗黑与 `Noto Serif SC Black`。
  - 全部图集为与原版一致的 8 位灰度 PNG（`≤ 1024×1024`），0 缺字、秒开不卡顿。
- **支持 29 条成就达成要求汉化（可选、保留英文成就名）**
  - PC 版成就界面的 29 条达成要求硬编码在 `HotlineMiami2.exe` 中，本仓库与发行包内置安全原地补丁脚本 `patch_achievements_exe.ps1`（严格按原字节槽位校验，自动创建 `HotlineMiami2.exe.orig.bak` 备份，卸载脚本可一键无痕还原）。
- **纯 `.patchwad` 非侵入式主体 MOD**
  - 主体 `HotlineMiami2_FullCN.patchwad` 不修改任何游戏本体文件，100% 兼容 Steam 最新版、Steam 成就与创意工坊关卡。

---

## 🛠️ 安装方法 / Installation

### Windows — 一键安装（推荐）
1. 从 [GitHub Releases](https://github.com/LnGXi/HotlineMiami2-Full-Chinese/releases/latest) 或 [Nexus Mods](https://www.nexusmods.com/hotlinemiami2wrongnumber/mods/25) 下载并**完整解压** `HotlineMiami2_FullCN_v1.0.zip`。
2. 双击运行 **`一键安装_Install.bat`**（自动读取 Windows 注册表真实“文档”路径，解决文档被挪到 D 盘 / OneDrive / `Documents\文档` 找不到目录的问题，并自动备份冲突的旧版 `conversationST.patchwad`）。
3. 结尾提示是否同时汉化 29 条成就达成要求时，输入 **`Y`** 并回车即可一并完成（不改成就名称，自动备份原版程序）。
4. 启动游戏，语言保持默认的 **English** 即可生效！
5. 如需卸载，双击 **`一键卸载_Uninstall.bat`** 即可无痕还原。

### Windows — 手动安装
1. 打开你的系统“文档”下的游戏存档目录：`文档\My Games\HotlineMiami2\`（若未生成，请先运行一次原版游戏）。
2. 新建全小写的 `mods` 文件夹，将 `HotlineMiami2_FullCN.patchwad` 复制进去（移走其他冲突汉化 `.patchwad`）。
3. 启动游戏（语言保持 English）。

### Steam Deck / Linux
- **Linux 原生版**：放入 `~/.local/share/HotlineMiami2/mods/HotlineMiami2_FullCN.patchwad`
- **Steam Deck（Proton 兼容层）**：放入 `~/.local/share/Steam/steamapps/compatdata/274170/pfx/drive_c/users/steamuser/My Documents/My Games/HotlineMiami2/mods/HotlineMiami2_FullCN.patchwad`

---

## ❓ 常见问题 / FAQ

- **Q：为什么不直接发 Steam 创意工坊订阅？**  
  《迈阿密热线2》的创意工坊仅用于关卡编辑器自定义战役，打包进去的 `.patchwad` 只在游玩该自定义战役时生效，无法作用于主菜单和本体剧情，因此全局汉化必须放到 `mods` 目录加载。
- **Q：会影响 Steam 成就吗？**  
  不会，成就与云存档均正常解锁。
- **Q：个别录像带封面关卡名（如 HOMICIDE / NO MERCY）为什么还是英文？**  
  它们硬编码在封面贴图或程序中（官方日文/俄文版同样保持英文），保留英文既能确保 Steam 正版稳定，也方便查阅攻略。

---

## 📄 开源许可与字体声明 / License & Font Credits

- 本仓库脚本与原创中文译文采用 **MIT License** 开源（见 [LICENSE](LICENSE)）。
- 所有中文字形均由以下 **SIL Open Font License 1.1** 开源字体渲染生成（见 [LICENSE_FONTS.txt](LICENSE_FONTS.txt)）：
  - **Noto Sans CJK SC** / **Noto Serif CJK SC** — Google & Adobe
  - **Sarasa Gothic (Sarasa Fixed SC)** — Belleve Invis (be5invis)
- AGAR v1.1 归档格式参考自 [TcT2k/HLMWadExplorer](https://github.com/TcT2k/HLMWadExplorer)。

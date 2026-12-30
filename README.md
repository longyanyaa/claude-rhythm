<p align="center">
  <img src="assets/logo.svg" alt="Claude 节奏 Logo" width="84" height="84">
</p>

<h1 align="center">Claude 节奏 · claude-rhythm</h1>

<p align="center">
  <strong>100% 原生 Antigravity 规则插件：让任何模型拥有 Claude 般的透明执行节奏</strong><br/>
  零 CDP 注入 · 不改主题配色 · 零后台常驻进程 · 零第三方依赖
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="MIT License"></a>
  <img src="https://img.shields.io/badge/Platform-Antigravity%20Plugin-D97757.svg" alt="Antigravity Plugin">
  <img src="https://img.shields.io/badge/Runtime-Zero%20Overhead-10B981.svg" alt="Zero Runtime Overhead">
</p>

---

## 为什么做「Claude 节奏」？

使用多步 Agent 写代码或排查故障时，常见两个让人抓狂的体验：
1. **静默黑盒**：Agent 一声不吭连续跑十几个工具，用户根本不知道它查到了什么、为什么改这个文件，只能干等；
2. **废话与浮夸收尾**：开口永远是“好的，我来帮你看看！”，还没验证测试就宣称“已经完全修复”。

**Claude 节奏（`claude-rhythm`）** 通过一份精炼的原生 Antigravity 规则插件（[rules/AGENTS.md](rules/AGENTS.md)），不改客户端代码、不跑后台服务、不占额外性能，直接将任意模型（尤其是 Gemini 等高性价比主力模型）的交互手感调教为 **“边做边汇报、主动维护步骤、实证后交付”** 的透明工作流。

---

## 4 条核心执行原则

| 原则 | 解决的痛点 | 实际表现 |
|---|---|---|
| **1. 中文思考与边做边汇报** | 静默多步黑盒、中英文思维割裂 | 中文提问时，思考过程与阶段汇报均优先使用简体中文；每批工具调用前用 1–2 句精炼同步“刚发现了什么 + 接下来查/改什么” |
| **2. 去空泛寒暄** | 开口废话拖慢阅读节奏 | 杜绝“好的，我来帮你看看 / Great question!”等套话，直接切入行动、假设或观测事实 |
| **3. 主动原生进度追踪** | 复杂任务进展不透明 | 3 步以上任务首轮自动调用原生 `update_steps` 与 `update_focus` 露出实时清单，每完成一步附 1–2 句过渡说明 |
| **4. 实证交付** | 没测就喊“修好了” | 绝不未经验证宣称成功；如实汇报运行输出与边界，结尾精炼总结结果、文件链接与下一步 |

### 效果对比示例

- **开启前**：
  > 好的，我来帮你看看这个报错！（随后静默执行 8 个命令……）已经帮你修好了！
- **开启后**：
  > 先读取报错堆栈与 `server.py` 路由入口定位 500 原因。 → *(执行工具)*
  > 已定位根因：`POST /api/config` 未拦截空 body 导致 `json.loads` 异常。接下来补上输入校验与回归测试并运行单测验证。 → *(执行工具)*
  > 回归测试 12/12 通过，已修复……

---

## 推荐搭配的 Antigravity 官方设置

配合以下 3 项官方原生设置，步骤流与上下文透明度体验最佳：

1. **设置 → 通用 → 界面布局**：选择 **软件工程（Software Engineering）**
2. **设置 → 外观 → 对话步骤**：切换为 **Verbose（详细）**
3. **设置 → 外观 → 高级设置 → 对话布局**：开启 **上下文与额度指示器**

> **配套推荐**：可与 **[双星系统 · BinaryStar Agents](https://github.com/longyanyaa/BinaryStar-Agents)**（Gemini 主力开发 + 固定 Claude Opus 稀缺顾问关口守护）无缝搭配，两者职责正交、零冲突。

---

## 快速安装

纯静态原生插件，**零运行依赖**，支持 macOS / Linux / Windows。

### macOS / Linux

```bash
git clone https://github.com/longyanyaa/claude-rhythm.git
cd claude-rhythm
bash scripts/install.sh
```

> 默认软链接至 `~/.gemini/config/plugins/claude-rhythm`（拉取更新即生效）；如需独立拷贝安装，请执行 `bash scripts/install.sh --copy`。卸载执行 `bash scripts/uninstall.sh`。

### Windows（PowerShell）

```powershell
git clone https://github.com/longyanyaa/claude-rhythm.git
cd claude-rhythm
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

> 卸载执行 `.\scripts\uninstall.ps1`。

### 启用方式

安装完成后，在 Antigravity 打开 **插件（Plugins / Customizations）**，确认 **「Claude 节奏」** 处于开启状态即可在所有新对话中全局生效（首次新目录如未显示，刷新或重启一次 Antigravity 即可）。

---

## 目录结构

```text
claude-rhythm/
├── plugin.json                # Antigravity 插件清单与推荐提示词
├── rules/
│   └── AGENTS.md              # 4 条 Claude 风格执行节奏核心规则
├── assets/
│   └── logo.svg               # 极简暖陶土星芒矢量图标
├── scripts/
│   ├── install.sh             # macOS / Linux 一键安装
│   ├── uninstall.sh           # macOS / Linux 一键卸载
│   ├── install.ps1            # Windows PowerShell 一键安装
│   ├── uninstall.ps1          # Windows PowerShell 一键卸载
│   └── validate.py            # 清单合法性与隐私防泄露自检脚本
├── .github/workflows/ci.yml   # 三平台自动化校验 CI
├── CHANGELOG.md
└── LICENSE                    # MIT License
```

## License

本项目采用 [MIT License](LICENSE) 开源。

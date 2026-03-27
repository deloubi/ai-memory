# SKILLS.md - 技能配置与管理中心

> **状态：** ✅ 已激活（2026-03-27）  
> **最后更新：** 2026-03-27T13:50+08:00

---

## 📊 技能总览

| 类别 | 数量 | 状态 |
|------|------|------|
| **核心技能** | 2 | ✅ 已激活 |
| **内容创作** | 15 | ✅ 就绪 |
| **发布运营** | 8 | ✅ 就绪 |
| **媒体生成** | 12 | ✅ 就绪 |
| **工具辅助** | 10 | ✅ 就绪 |
| **总计** | 47 | ✅ 全部可用 |

---

## 🧠 核心技能（必须启用）

### 1. elite-memory-skill 🧠
**位置：** `skills/elite-memory-skill/`  
**状态：** ✅ 已激活  
**用途：** 记忆管理系统

**配置：**
```bash
# 环境变量（可选 - 飞书通知）
FEISHU_USER_ID=ou_acb9986db58cce8236c98a5a285505e2
```

**自动化任务：**
| 时间 | 任务 | 触发方式 |
|------|------|----------|
| 每次对话后 | 实时写入临时记忆 | 自动 |
| 每日 08:00 | 读取昨日记忆 + 创建今日记忆 | 心跳检查 |
| 每日 23:55 | Git 同步到 GitHub | 心跳检查（可选） |

**使用方法：**
```bash
# 初始化
node skills/elite-memory-skill/scripts/init.mjs

# 分析对话并写入记忆
node skills/elite-memory-skill/scripts/analyze.mjs "对话内容" --topic "主题"

# 查看状态
node skills/elite-memory-skill/scripts/status.mjs
```

**触发场景：**
- ✅ 用户表达偏好 → 立即写入 MEMORY.md
- ✅ 用户做出决策 → 写入当日记忆 + MEMORY.md
- ✅ 发现错误/教训 → 写入当日记忆
- ✅ 项目相关上下文 → 写入 memory/projects/[project].md

---

### 2. proactive-agent 🦞
**位置：** `skills/proactive-agent/`  
**状态：** ✅ 已激活  
**用途：** 主动型 Agent 架构

**核心功能：**
- WAL 协议（预写日志）
- 工作缓冲区（上下文>60% 时启用）
- 自愈能力（尝试 10 种方法才求助）
- 主动惊喜（定期问"我能做什么让你惊喜的事？"）

**触发场景：**
- ✅ 心跳检查时 → 执行 HEARTBEAT.md
- ✅ 上下文>60% → 启用工作缓冲区
- ✅ 检测到用户偏好/决策 → WAL 协议写入 SESSION-STATE.md
- ✅ 每周 → 反向提示问用户

---

## 📝 内容创作技能

| 技能 | 位置 | 用途 | 状态 |
|------|------|------|------|
| **ricoxueai** | `skills/ricoxueai/` | 文案 + 图片生成 | ✅ 就绪 |
| **copywriting** | `skills/copywriting/` | 文案创作 | ✅ 就绪 |
| **content-strategy** | `skills/content-strategy/` | 内容策略 | ✅ 就绪 |
| **brainstorming** | `skills/brainstorming/` | 头脑风暴 | ✅ 就绪 |
| **humanize-chinese** | `skills/humanize-chinese/` | 中文去 AI 味 | ✅ 就绪 |
| **humanize-ai-text** | `skills/humanize-ai-text/` | 英文去 AI 味 | ✅ 就绪 |
| **summarize** | `skills/summarize/` | 内容总结 | ✅ 就绪 |
| **baoyu-translate** | `skills/baoyu-translate/` | 翻译 | ✅ 就绪 |

**使用计划：**
- 文案创作 → ricoxueai (qwen-turbo 模型)
- 300 字以上 → 自动 humanize-chinese 去 AI 味
- 长内容总结 → summarize

---

## 🚀 发布运营技能

| 技能 | 位置 | 用途 | 状态 |
|------|------|------|------|
| **xiaohongshu-post** | `skills/xiaohongshu-post/` | 小红书发布 | ✅ 就绪 |
| **xiaohongshu-ops-skill** | `skills/xiaohongshu-ops-skill/` | 小红书运营 | ✅ 就绪 |
| **xiaohongshu-mcp** | `skills/xiaohongshu-mcp/` | 小红书 MCP | ✅ 就绪 |
| **baoyu-post-to-wechat** | `skills/baoyu-post-to-wechat/` | 微信公众号 | ✅ 就绪 |
| **baoyu-post-to-weibo** | `skills/baoyu-post-to-weibo/` | 微博 | ✅ 就绪 |
| **baoyu-post-to-x** | `skills/baoyu-post-to-x/` | Twitter/X | ✅ 就绪 |
| **video-generator-auto-post** | `skills/video-generator-auto-post/` | 视频自动发布 | ✅ 就绪 |

**使用计划：**
- 小红书 → xiaohongshu-post + xhs_publish_success.py
- 多平台分发 → video-generator-auto-post

---

## 🎨 媒体生成技能

| 技能 | 位置 | 用途 | 状态 |
|------|------|------|------|
| **baoyu-image-gen** | `skills/baoyu-image-gen/` | 图片生成 | ✅ 就绪 |
| **qwen-image-gen** | `skills/qwen-image-gen/` | 千问画图 | ✅ 就绪 |
| **jimeng** | `skills/jimeng-t2i-i2i-image-generator/` | 即梦画图 | ✅ 就绪 |
| **kling-video-generator** | `skills/kling-video-generator/` | 可灵视频 | ✅ 就绪 |
| **seedance-ai-video** | `skills/seedance-ai-video/` | 视频生成 | ✅ 就绪 |
| **ai-video-generation** | `skills/ai-video-generation/` | AI 视频 | ✅ 就绪 |
| **ai-video-script** | `skills/ai-video-script/` | 视频脚本 | ✅ 就绪 |
| **image-to-video** | `skills/image-to-video/` | 图转视频 | ✅ 就绪 |
| **baoyu-cover-image** | `skills/baoyu-cover-image/` | 封面图 | ✅ 就绪 |
| **baoyu-xhs-images** | `skills/baoyu-xhs-images/` | 小红书配图 | ✅ 就绪 |

**使用计划：**
- 小红书配图 → baoyu-xhs-images 或 ricoxueai (flux-pro)
- 视频生成 → kling-video-generator 或 seedance-ai-video

---

## 🛠️ 工具辅助技能

| 技能 | 位置 | 用途 | 状态 |
|------|------|------|------|
| **tavily-search** | `skills/tavily-search/` | 网络搜索 | ✅ 就绪 |
| **browser-automation** | `skills/browser-automation-2/` | 浏览器自动化 | ✅ 就绪 |
| **agent-browser** | `skills/agent-browser/` | 浏览器操作 | ✅ 就绪 |
| **mcp-finder** | `skills/mcp-finder/` | MCP 查找 | ✅ 就绪 |
| **find-skills** | `skills/find-skills/` | 技能搜索 | ✅ 就绪 |
| **skill-vetter** | `skills/skill-vetter/` | 技能安全审核 | ✅ 就绪 |
| **gog** | `skills/gog/` | Google Workspace | ✅ 就绪 |
| **ontology** | `skills/ontology/` | 知识图谱 | ✅ 就绪 |
| **paperclip** | `skills/paperclip/` | 文件处理 | ✅ 就绪 |
| **whisper-transcribe** | `skills/whisper-transcribe/` | 语音转文字 | ✅ 就绪 |

---

## 📋 技能启用检查清单

### 新技能安装流程（必须遵守）

```
1. 安装技能
   ↓
2. 读取 SKILL.md 了解配置要求
   ↓
3. 检查依赖（环境变量、二进制文件、API Key）
   ↓
4. 初始化配置（如有 init 脚本）
   ↓
5. 添加到 SKILLS.md 并标注状态
   ↓
6. 测试基本功能
   ↓
7. 制定使用计划（触发场景 + 使用方法）
   ↓
8. 更新 TOOLS.md（如需特殊配置）
```

### 定期检查（心跳时）

- [ ] 检查新安装的 skills 是否已配置
- [ ] 验证核心技能（elite-memory + proactive）是否正常工作
- [ ] 更新 SKILLS.md 状态
- [ ] 清理未使用的技能

---

## 🔧 配置状态

### 环境变量
| 变量 | 值 | 用途 | 状态 |
|------|-----|------|------|
| `FEISHU_USER_ID` | ou_acb9986db58cce8236c98a5a285505e2 | 飞书通知 | ⚠️ 待配置 |
| `RICOXUEAI_API_KEY` | sk-VUWLoyR1MwI1RZcvDBmxYDsLNQsvi1iiUAQ1wdztJiUsFMgS | RicoXueAI | ✅ 已配置 |

### 依赖检查
| 依赖 | 用途 | 状态 |
|------|------|------|
| `git` | elite-memory-skill 同步 | ✅ 已安装 |
| `node` | elite-memory-skill 脚本 | ✅ 已安装 |
| `python` | 各类 Python 脚本 | ✅ 已安装 |

---

## 📅 使用日历

### 每日自动化
| 时间 | 任务 | 技能 |
|------|------|------|
| 08:00 | 读取昨日记忆 + 创建今日记忆 | elite-memory-skill |
| 每次对话 | 实时写入临时记忆 | elite-memory-skill |
| 23:55 | Git 同步记忆到 GitHub | elite-memory-skill |

### 每周自动化
| 时间 | 任务 | 技能 |
|------|------|------|
| 周一 09:00 | 反向提示问用户 | proactive-agent |
| 周日 20:00 | 记忆压缩提炼 | elite-memory-skill |

---

## 🚨 故障排查

### elite-memory-skill
```bash
# 检查状态
node skills/elite-memory-skill/scripts/status.mjs

# 查看日志
tail -f C:\Users\xiany\.openclaw\workspace\logs\memory-*.log

# 手动同步
node skills/elite-memory-skill/scripts/sync.mjs
```

### proactive-agent
- 检查 HEARTBEAT.md 是否执行
- 检查 SESSION-STATE.md 是否更新
- 检查 memory/working-buffer.md 是否在上下文>60% 时启用

---

**维护者：** 小鱼 🐟  
**最后审查：** 2026-03-27

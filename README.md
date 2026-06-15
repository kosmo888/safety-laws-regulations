# 🛡️ safety-laws-regulations

[![skills.sh](https://skills.sh/b/kosmo888/safety-laws-regulations)](https://skills.sh/kosmo888/safety-laws-regulations)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-1.2.0-blue)]()

> 中国安全生产法律法规体系完整知识库 — 安全生产工程师的随身法规库 + 隐患查罚引擎

## 一键安装

```bash
npx skills add kosmo888/safety-laws-regulations
```

或通过 Hermes Agent：

```bash
hermes skills install kosmo888/safety-laws-regulations
```

## 这是什么？

`safety-laws-regulations` 是一个面向 AI Agent 的安全生产法规知识库 Skill。它不只是法规汇编——它是一个**安全工程师日常工作中能直接用的知识工具**。

核心能力：**说一个隐患 → 告诉你违反哪条、罚多少钱、是不是重大隐患、怎么免责。**

## 覆盖范围

| 层级 | 数量 | 内容 |
|------|------|------|
| 法律 | 15 部 | 安全生产法、消防法、突发事件应对法、职业病防治法、特种设备安全法… |
| 行政法规 | 18 部 | 安全生产许可证条例、危化品管理条例、事故报告条例… |
| 部门规章 | 10 部 | 2026 年新行政处罚办法、工贸重大隐患判定标准、有限空间作业规定… |
| 国家标准 | 8 个 | GB30871-2022 特殊作业规范、GB55037-2022 建筑防火… |
| 行业专项 | 5 个 | 工贸、危化品、矿山、建筑、消防 |
| 检查清单 | 3 套 | 通用 47 项、危化品 24 项、建筑 23 项 |

## 核心功能

### 🔥 隐患→条款→罚则映射

描述一个安全隐患，自动定位违反的法律条款、处罚金额、是否属于重大隐患：

> "有限空间作业未审批" → 违反《安全生产法》第43条 + 工贸13号令 → 罚3万以下→5-10万 → **[重大隐患]** ⚠️

### 🔥 处罚速查表

按事故等级/违法行为快速计算罚款：

- 特别重大事故：单位罚 1000万-**1亿元**（2026年新标准）
- 主要负责人：年收入 40%-**100%**
- 按日连续处罚、双罚制、从业禁止

### 🔥 尽职免责指南

安全员/安全总监的"保命清单"——出了事故怎么证明自己尽责了？必须留存哪些履职痕迹？

### 🔥 特种作业 + 特种设备 双速查

- 特种作业（应急部）：电工/焊工/高处/危化工艺 → 3年复审
- 特种设备（市监局）：叉车/起重机/电梯/锅炉 → 4年复审

### 🔥 事故报告时效

一小时内报政府，逐级上报两小时。含报告模板和速记口诀。

## 使用示例

加载 Skill 后，直接问：

```
"化工厂未安装可燃气体报警装置，怎么罚？"
"我是安全员，出了事故怎么证明自己尽责了？"
"叉车证和电工证复审周期一样吗？"
"发生较大事故，1小时内没上报会怎样？"
"建筑工地哪些属于危大工程？"
```

详见 [`examples/`](examples/) 目录。

## 文件结构

```
safety-laws-regulations/
├── SKILL.md                    # 主入口：法规体系总览 + 使用指南
├── README.md                   # 本文件
├── README_EN.md                # English version
├── LICENSE                     # MIT
├── examples/
│   ├── case-1-hazard-query.md  # 案例1：隐患查罚
│   ├── case-2-penalty-calc.md  # 案例2：处罚计算
│   └── case-3-duty-defense.md  # 案例3：尽职免责
├── references/
│   ├── laws.md                 # 法律层全文精要
│   ├── regulations.md          # 行政法规层
│   ├── departmental.md         # 部门规章层
│   ├── standards.md            # 关键国标/行标
│   ├── hazard-mapping.md       # ★ 隐患→条款→罚则映射
│   ├── penalties.md            # ★ 处罚速查表
│   ├── personal-duty.md        # ★ 尽职免责/履职痕迹
│   ├── special-operations.md   # ★ 特种作业+特种设备双速查
│   ├── accident-reporting.md   # ★ 事故报告时效
│   ├── safety-fee-standards.md # 安全费用提取标准
│   ├── local/
│   │   └── shandong.md         # 山东省地方性法规（样板）
│   ├── industry/
│   │   ├── chemical.md         # 危化品专项
│   │   ├── mining.md           # 矿山专项
│   │   ├── construction.md     # 建筑专项
│   │   ├── industrial.md       # 工贸专项
│   │   └── fire.md             # 消防专项
│   └── checklists/
│       ├── general.md          # 通用安全检查清单
│       ├── chemical.md         # 危化品检查清单
│       └── construction.md     # 建筑检查清单
└── scripts/
    └── weekly-update.sh        # 每周一 9:00 自动更新
```

## 自动更新

每周一 9:00 自动检索应急管理部官网和全国人大网，发现新法规自动补充到知识库。

## 版本历史

| 版本 | 日期 | 变更 |
|------|------|------|
| v1.2.0 | 2026-06-15 | 鲁班精雕：新增 README/EN、examples/、地方性法规样板(山东)、marketplace.json |
| v1.0.0 | 2026-06-15 | 初始版本：15部法律+18部行政法规+10部规章+8个国标+隐患映射+处罚速查+行业专项 |

## 贡献

欢迎提交 Issue 或 PR。添加新法规请参考 [`references/`](references/) 目录中的现有格式。

## 许可

MIT License © 2026 kosmo888

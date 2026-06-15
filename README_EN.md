# 🛡️ safety-laws-regulations

[![skills.sh](https://skills.sh/b/kosmo888/safety-laws-regulations)](https://skills.sh/kosmo888/safety-laws-regulations)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-1.1.0-blue)]()

> Complete knowledge base of Chinese safety production laws and regulations — A safety engineer's pocket legal library + hazard-to-penalty lookup engine

## Quick Install

```bash
npx skills add kosmo888/safety-laws-regulations
```

Or via Hermes Agent:

```bash
hermes skills install kosmo888/safety-laws-regulations
```

## What is this?

`safety-laws-regulations` is an AI Agent Skill for Chinese workplace safety regulations. It's not just a law compilation — it's a **practical tool safety engineers use daily**.

Core capability: **Describe a hazard → Get the violated article, penalty amount, major hazard warning, and liability defense guide.**

## Coverage

| Level | Count | Content |
|-------|-------|---------|
| Laws | 15 | Work Safety Law, Fire Protection Law, Emergency Response Law, Occupational Disease Prevention Law... |
| Administrative Regulations | 18 | Safety Production Permit Regulations, Hazardous Chemicals Regulations, Accident Reporting Regulations... |
| Departmental Rules | 10 | 2026 Administrative Penalty Measures, Major Hazard Criteria for Industrial Enterprises, Confined Space Regulations... |
| National Standards | 8 | GB30871-2022 Special Operations, GB55037-2022 Building Fire Protection... |
| Industry Modules | 5 | Industrial & Trade, Chemical, Mining, Construction, Fire |
| Checklists | 3 | General (47 items), Chemical (24 items), Construction (23 items) |

## Key Features

### 🔥 Hazard → Article → Penalty Mapping

Describe a safety hazard → automatically locate the violated legal article, penalty amount, and major hazard status.

### 🔥 Penalty Quick Reference

Calculate fines by accident level or violation type. Includes 2026 updated standards (up to ¥100M for extraordinarily serious accidents).

### 🔥 Personal Liability Defense Guide

The "survival checklist" for safety officers — what records must you keep to prove due diligence?

### 🔥 Special Operations + Special Equipment Dual Lookup

- Special Operations (Ministry of Emergency Management): Electrician/Welder/Height → 3-year renewal
- Special Equipment (SAMR): Forklift/Crane/Elevator/Boiler → 4-year renewal

### 🔥 Accident Reporting Timeline

Report within 1 hour. Escalate every 2 hours. Includes reporting template.

## Usage Examples

After loading the Skill, just ask:

```
"A chemical plant hasn't installed combustible gas alarms — what's the penalty?"
"I'm a safety officer — how do I prove due diligence after an accident?"
"What's the difference between a forklift license and an electrician license renewal?"
"A major accident happened — what's the reporting deadline?"
```

See [`examples/`](examples/) for detailed walkthroughs.

## File Structure

```
safety-laws-regulations/
├── SKILL.md                    # Main entry: regulation system overview + usage guide
├── README.md                   # This file (Chinese)
├── README_EN.md                # English version
├── LICENSE                     # MIT
├── examples/                   # Usage examples
├── references/                 # Core knowledge base
│   ├── laws.md                 # Laws (full text essentials)
│   ├── regulations.md          # Administrative regulations
│   ├── departmental.md         # Departmental rules
│   ├── standards.md            # National/industry standards
│   ├── hazard-mapping.md       # ★ Hazard → Article → Penalty
│   ├── penalties.md            # ★ Penalty quick reference
│   ├── personal-duty.md        # ★ Due diligence defense
│   ├── special-operations.md   # ★ Special ops + equipment
│   ├── accident-reporting.md   # ★ Accident reporting
│   ├── safety-fee-standards.md # Safety fee standards
│   ├── local/                  # Local regulations (by province)
│   ├── industry/               # Industry-specific modules
│   └── checklists/             # Inspection checklists
└── scripts/
    └── weekly-update.sh        # Weekly auto-update (Mon 9:00)
```

## Auto-Update

Every Monday at 9:00 AM, automatically checks the Ministry of Emergency Management website and NPC website for new regulations, updating the knowledge base accordingly.

## Version History

| Version | Date | Changes |
|---------|------|---------|
| v1.1.0 | 2026-06-15 | Luban polish: README/EN, examples/, local regulation template (Shandong), marketplace.json |
| v1.0.0 | 2026-06-15 | Initial release: 15 laws + 18 regulations + 10 rules + 8 standards + hazard mapping + penalty lookup + industry modules |

## Contributing

Issues and PRs welcome. To add new regulations, follow the format in [`references/`](references/).

## License

MIT License © 2026 kosmo888

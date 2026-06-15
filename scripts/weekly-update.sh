#!/bin/bash
# weekly-update.sh - 安全生产法规知识库周更脚本
# 每周一 9:00 自动执行，检索最新安全生产法规变化
# 路径: ~/.hermes/skills/productivity/safety-laws-regulations/scripts/

set -euo pipefail

SKILL_DIR="/home/agent/.hermes/skills/productivity/safety-laws-regulations"
LOG_FILE="/home/agent/.hermes/cron/output/safety-laws-update-$(date +%Y%m%d).log"
CHANGES_FILE="/tmp/safety-laws-changes-$(date +%Y%m%d).md"

# 确保日志目录存在
mkdir -p "$(dirname "$LOG_FILE")"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"
}

log "========== 安全生产法规周更开始 =========="

# ============================================================
# 1. 检索应急管理部官网最新发布
# ============================================================
log "Step 1: 检索应急管理部官网..."

MEM_URL="https://www.mem.gov.cn/fw/flfgbz/fg/"
NOVELTY_FOUND=false

# 用 web_search 工具检索（通过 Python 脚本调用）
python3 << 'PYEOF' 2>&1 | tee -a "$LOG_FILE"
import urllib.request
import urllib.error
import re
import json
import sys

# 尝试直接获取应急管理部法规页面
urls = [
    "https://www.mem.gov.cn/fw/flfgbz/fg/",
    "https://www.mem.gov.cn/fw/flfgbz/fg/xzfg_6144/",
]

for url in urls:
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(req, timeout=15) as resp:
            html = resp.read().decode("utf-8", errors="replace")
            # 提取法规标题和日期
            titles = re.findall(r'<a[^>]*>([^<]*条例[^<]*|[^<]*办法[^<]*|[^<]*规定[^<]*|[^<]*安全生产[^<]*)</a>', html)
            dates = re.findall(r'(\d{4}-\d{2}-\d{2})', html)
            if titles:
                print(f"FOUND_TITLES from {url}:")
                for t in titles[:20]:
                    print(f"  - {t.strip()}")
            if dates:
                latest_dates = sorted(set(dates), reverse=True)[:5]
                print(f"LATEST_DATES: {latest_dates}")
    except Exception as e:
        print(f"ERROR fetching {url}: {e}")

print("DONE_STEP1")
PYEOF

# ============================================================
# 2. 检索全国人大网新修法
# ============================================================
log "Step 2: 检索全国人大网..."

python3 << 'PYEOF' 2>&1 | tee -a "$LOG_FILE"
import urllib.request
import urllib.error
import re

npc_urls = [
    "http://www.npc.gov.cn/npc/c1773/c1848/c21114/aqscfxzca/",
]

for url in npc_urls:
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(req, timeout=15) as resp:
            html = resp.read().decode("utf-8", errors="replace")
            titles = re.findall(r'<a[^>]*>([^<]*安全生产[^<]*)</a>', html)
            if titles:
                print(f"FOUND_TITLES from {url}:")
                for t in titles[:10]:
                    print(f"  - {t.strip()}")
    except Exception as e:
        print(f"ERROR fetching {url}: {e}")

print("DONE_STEP2")
PYEOF


# ============================================================
# 2.5. 检索山东省地方性法规
# ============================================================
log "Step 2.5: 检索山东省应急管理厅和山东省人大..."

python3 << 'PYEOF' 2>&1 | tee -a "$LOG_FILE"
import urllib.request
import urllib.error
import re

sd_urls = [
    "http://yjgl.shandong.gov.cn/zwgk/zcfg/",
    "http://www.sdrd.gov.cn/",
]

for url in sd_urls:
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(req, timeout=15) as resp:
            html = resp.read().decode("utf-8", errors="replace")
            titles = re.findall(r'<a[^>]*>([^<]*(?:安全生产|条例|办法|规定|标准)[^<]*)</a>', html)
            if titles:
                print(f"FOUND_TITLES from {url}:")
                for t in titles[:10]:
                    print(f"  - {t.strip()}")
    except Exception as e:
        print(f"ERROR fetching {url}: {e}")

print("DONE_STEP2.5")
PYEOF

# ============================================================
# 3. 对比已有清单
# ============================================================
log "Step 3: 对比已有清单..."

python3 << 'PYEOF' 2>&1 | tee -a "$LOG_FILE"
import os
import re
from datetime import datetime, timedelta

skill_dir = "/home/agent/.hermes/skills/productivity/safety-laws-regulations/references"

# 统计当前已有法规数量
law_count = 0
for fname in ["laws.md", "regulations.md", "departmental.md", "standards.md"]:
    fpath = os.path.join(skill_dir, fname)
    if os.path.exists(fpath):
        with open(fpath) as f:
            content = f.read()
            # 统计 ### 标题数量（每个法规一个 ### 标题）
            count = len(re.findall(r'^###\s', content, re.MULTILINE))
            law_count += count
            print(f"  {fname}: {count} entries")

print(f"  TOTAL: {law_count} entries in knowledge base")

# 检查最后更新日期
skill_md = os.path.join(os.path.dirname(skill_dir), "SKILL.md")
if os.path.exists(skill_md):
    mtime = datetime.fromtimestamp(os.path.getmtime(skill_md))
    days_ago = (datetime.now() - mtime).days
    print(f"  Last SKILL.md update: {mtime.strftime('%Y-%m-%d')} ({days_ago} days ago)")

print("DONE_STEP3")
PYEOF

# ============================================================
# 4. 生成更新简报
# ============================================================
log "Step 4: 生成更新简报..."

cat > "$CHANGES_FILE" << 'EOF'
# 安全生产法规周更简报

$(date '+%Y年%m月%d日')

---

## 本周检索结果

### 应急管理部

$(if [ -s /tmp/mem_new_laws.txt ]; then cat /tmp/mem_new_laws.txt; else echo "本周无新发布法规。"; fi)

### 全国人大

$(if [ -s /tmp/npc_new_laws.txt ]; then cat /tmp/npc_new_laws.txt; else echo "本周无新修法。"; fi)

---

## 知识库状态

- 法律层：$(grep -c "^### " /home/agent/.hermes/skills/productivity/safety-laws-regulations/references/laws.md || echo "?") 部
- 行政法规层：$(grep -c "^### " /home/agent/.hermes/skills/productivity/safety-laws-regulations/references/regulations.md || echo "?") 部
- 部门规章层：$(grep -c "^### " /home/agent/.hermes/skills/productivity/safety-laws-regulations/references/departmental.md || echo "?") 部
- 国标/行标：$(grep -c "^### " /home/agent/.hermes/skills/productivity/safety-laws-regulations/references/standards.md || echo "?") 个

---

> 自动生成于 $(date '+%Y-%m-%d %H:%M') | safety-laws-regulations weekly-update
EOF

log "简报已生成: $CHANGES_FILE"

# ============================================================
# 5. 推送 Telegram 简报
# ============================================================
log "Step 5: 推送 Telegram 简报..."

# 通过 Hermes 的 send_message 机制推送（由 cron 任务后续处理）
# 简报内容写入标准输出，cron 任务会自动推送到 Telegram
cat "$CHANGES_FILE"

log "========== 安全生产法规周更完成 =========="
log "日志文件: $LOG_FILE"
log "简报文件: $CHANGES_FILE"

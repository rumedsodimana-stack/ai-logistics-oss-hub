#!/usr/bin/env bash
# Shallow clone repos matching a category into _scratch/ (gitignored).
# Usage: ./scripts/shallow-clone-tier.sh shipping
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TIER="${1:-}"
SCRATCH="$ROOT/_scratch"
mkdir -p "$SCRATCH"
cd "$SCRATCH"

python3 << PY
import os, re, sys
tier = "${TIER}".lower()
root = "${ROOT}"
manifest = os.path.join(root, "manifest", "repos.yaml")
text = open(manifest).read()
blocks = text.split("  - slug:")
for b in blocks[1:]:
    m_slug = re.search(r"^\s*(\S+)", b, re.M)
    m_cat = re.search(r"^\s*category:\s*(\S+)", b, re.M)
    m_up = re.search(r"^\s*upstream:\s*(\S+)", b, re.M)
    if not (m_slug and m_cat and m_up):
        continue
    if tier and m_cat.group(1) != tier:
        continue
    slug = m_slug.group(1)
    url = m_up.group(1)
    if os.path.exists(slug):
        print("skip", slug)
        continue
    print("clone", slug, url)
    rc = os.system(f"git clone --depth 1 {url} {slug}")
    if rc != 0:
        sys.exit(rc)
PY

#!/usr/bin/env bash
# Add every repo from manifest/repos.yaml as a git submodule under upstream/
# WARNING: Very large total download.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  echo "Run from hub root after: git init"
  exit 1
fi

mkdir -p upstream
export ROOT

python3 << 'PY'
import os, re, subprocess
root = os.environ["ROOT"]
manifest = os.path.join(root, "manifest", "repos.yaml")
blocks = open(manifest).read().split("  - slug:")
pairs = []
for b in blocks[1:]:
    m_slug = re.search(r"^\s*(\S+)", b, re.M)
    m_up = re.search(r"^\s*upstream:\s*(\S+)", b, re.M)
    if m_slug and m_up:
        pairs.append((m_slug.group(1), m_up.group(1)))
for slug, url in pairs:
    path = os.path.join("upstream", slug)
    if os.path.exists(path) and os.listdir(path):
        print(f"skip non-empty: {path}")
        continue
    subprocess.run(["git", "submodule", "add", "-f", url, path], cwd=root, check=False)
print(f"processed {len(pairs)} entries (check output for failures)")
PY

echo "Tip: git submodule update --init --recursive --depth 1"

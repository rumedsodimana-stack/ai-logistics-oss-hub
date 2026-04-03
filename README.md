# AI Logistics OSS Hub

One **meta-repository** that catalogs, documents, and optionally **links** (via Git submodules) the open-source projects referenced in our logistics platform research. It does **not** copy upstream code into one tree (that would break licenses and be unmaintainable). Instead it **glues** work with:

- a **machine-readable manifest** of every upstream repo
- **documentation** copied from the master reference
- **optional submodules** under `upstream/` (run the script when you want full local checkouts)
- notes on **architecture** and legal review

## Why not one mega-repo of vendored code?

Combining dozens of unrelated projects (Java, Go, Python, C++, Rust, etc.) by copying source violates **attribution and license** requirements, creates **permanent fork debt**, and blocks updates. The standard pattern is:

- **This repo** = your “hub”: docs + manifest + integration notes + optional submodules
- **Upstream** = stays the source of truth; you pin SHAs in submodule or manifest

## Quick start

```bash
cd ai-logistics-oss-hub
# Read the catalog
cat manifest/repos.yaml

# Optional: add all upstreams as submodules (large clone; run once on a fast machine)
./scripts/submodule-add-all.sh

# Or shallow-clone a subset for reading only
./scripts/shallow-clone-tier.sh shipping
```

## Publish under Geetha’s GitHub account

This workspace **cannot** authenticate as Geetha. On her machine (or after `gh auth login` as her user):

1. Create an empty repo on GitHub, e.g. `geetha/ai-logistics-oss-hub` (replace with her real username or org).
2. From this directory:

```bash
git init
git add .
git commit -m "Initial OSS hub: manifest, docs, submodule glue scripts"
git branch -M main
git remote add origin https://github.com/GEETHA_USER_OR_ORG/ai-logistics-oss-hub.git
git push -u origin main
```

If you intend to use **rumedsodimana-stack** instead, use that account’s URL the same way.

## Layout

| Path | Purpose |
|------|---------|
| `manifest/repos.yaml` | All discovered repositories with category and URL |
| `docs/AI_Logistics_OS_Master_Reference.md` | Strategy + feature + OSS mapping (snapshot) |
| `docs/INTEGRATION_NOTES.md` | How layers fit together; what to build vs reuse |
| `scripts/submodule-add-all.sh` | Adds each repo under `upstream/<name>` |
| `scripts/shallow-clone-tier.sh` | Clone one category into `_scratch/` (gitignored) |
| `upstream/` | Submodules only after you run the submodule script (empty at first) |

## License

The **hub’s** original files (manifest, scripts, docs we authored) are **MIT** unless you change `LICENSE`. Each **upstream** project keeps its own license; see each submodule’s `LICENSE` file.

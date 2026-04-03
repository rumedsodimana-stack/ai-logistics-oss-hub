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

## Publish as its own GitHub repository

This hub is meant to live in a **standalone repo** (not inside your product app repo). Typical flow:

**Option A — GitHub CLI** (from this directory, after `gh auth login`):

```bash
gh repo create ai-logistics-oss-hub --public --source=. --remote=origin --push
```

Use `--private` instead of `--public` if you prefer.

**Option B — Manual**

1. Create an empty repo on GitHub (any user or org).
2. From this directory:

```bash
git remote add origin https://github.com/OWNER/ai-logistics-oss-hub.git
git push -u origin main
```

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

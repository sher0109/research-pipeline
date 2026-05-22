# Research Pipeline for Claude Code

Multi-agent pipeline for academic literature review and paper writing, built for Claude Code.

## Agents

| Agent | Role |
|---|---|
| `research-pipeline` | Orchestrator — coordinates all agents in sequence |
| `paper-scout` | Searches arXiv, OpenAlex, Semantic Scholar |
| `literature-analyst` | Reads and analyzes papers in depth |
| `gap-finder` | Identifies research gaps and opportunities |
| `related-work-writer` | Writes Related Work section in LaTeX |
| `citation-verifier` | Verifies all citations before submission |

## Required MCP Servers

Install these before using the pipeline:

```bash
# arXiv
uvx arxiv-mcp-server

# Semantic Scholar
uvx semantic-scholar-mcp

# OpenAlex
npm install -g openalex-research-mcp

# Fetch (for PDFs)
uvx mcp-server-fetch
```

Add them to your `~/.claude.json` under `projects["/your/project"].mcpServers`.

## Install

```bash
# In your project directory
bash <(curl -s https://raw.githubusercontent.com/sher0109/research-pipeline/main/setup.sh)

# Or clone and run
git clone https://github.com/sher0109/research-pipeline.git
cd research-pipeline
bash setup.sh /path/to/your/project
```

## Usage

```
/research-pipeline transformers for time series
```

Or just describe your goal in natural language — Claude will invoke the pipeline automatically.

## Pipeline Flow

```
/research-pipeline [topic]
        │
        ├── paper-scout        → finds papers across 3 databases
        ├── literature-analyst → reads and extracts structured info
        ├── gap-finder         → identifies research gaps
        │       [checkpoint: review results before writing]
        └── related-work-writer → produces LaTeX + BibTeX
```

After writing, run `citation-verifier` on your `.bib` file before submission.

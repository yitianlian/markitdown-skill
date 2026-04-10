# markitdown-skill

A [Claude Code](https://claude.ai/code) skill for [Microsoft MarkItDown](https://github.com/microsoft/markitdown) — convert any document to Markdown with one command.

## One-Line Install

```bash
curl -fsSL https://raw.githubusercontent.com/yitianlian/markitdown-skill/main/install.sh | bash
```

This installs both:
- **markitdown CLI** — via `uv tool` / `pipx` / `pip` (auto-detected)
- **Claude Code skill** — to `~/.claude/skills/markitdown/`

## Manual Install

### Step 1: Install markitdown

```bash
# Pick one (uv is recommended — fastest, no conflicts)
uv tool install 'markitdown[all]'
pipx install 'markitdown[all]'
pip install 'markitdown[all]'
```

### Step 2: Install the skill

```bash
mkdir -p ~/.claude/skills/markitdown
cp SKILL.md ~/.claude/skills/markitdown/SKILL.md
```

## Usage

In Claude Code:

```
/markitdown report.pdf
/markitdown slides.pptx -o slides.md
/markitdown data.xlsx
/markitdown https://example.com
/markitdown ./documents/           # batch convert
```

Or just ask naturally:
> "Convert this PDF to markdown"
> "Read this docx file and summarize it"
> "把这个 Excel 转成 markdown"

## Supported Formats

| Format | Extensions |
|--------|-----------|
| PDF | `.pdf` |
| Word | `.docx` |
| PowerPoint | `.pptx` |
| Excel | `.xlsx`, `.xls` |
| HTML | `.html`, `.htm` |
| CSV | `.csv` |
| JSON | `.json` |
| XML | `.xml` |
| Images | `.jpg`, `.png`, `.gif`, `.webp` |
| Audio | `.mp3`, `.wav` (requires ffmpeg) |
| Email | `.msg` |
| eBook | `.epub` |
| Archives | `.zip` |
| URLs | `http://...`, `https://...` |

## How It Works

```
User: /markitdown report.pdf
                │
                ▼
    Claude Code invokes skill
                │
                ▼
    markitdown CLI converts file
                │
                ▼
    Markdown output returned to conversation
```

The skill wraps Microsoft's [markitdown](https://github.com/microsoft/markitdown) tool, which uses format-specific parsers (pdfminer, mammoth, python-pptx, etc.) to extract structured content and convert it to clean Markdown.

## Requirements

- Python 3.10+
- [Claude Code](https://claude.ai/code) (for the skill)
- One of: `uv`, `pipx`, or `pip`

## License

MIT

## Acknowledgments

- [Microsoft MarkItDown](https://github.com/microsoft/markitdown) — the underlying conversion engine

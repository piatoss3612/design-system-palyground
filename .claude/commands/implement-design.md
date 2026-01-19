---
description: Implements Figma designs from Linear tickets or Figma URLs for Flutter
argument-hint: "<LINEAR-ID | FIGMA-URL> [--examples widgetbook|none]"
allowed-tools: mcp__linear__get_issue, mcp__figma__get_design_context, mcp__figma__get_screenshot, mcp__figma__get_metadata, mcp__figma__get_code_connect_map, Read, Write, Edit, Glob, Grep, AskUserQuestion, Bash
---

You are implementing a Figma design using the design-implementer skill.

## Parse Arguments

Parse the following arguments from: `$ARGUMENTS`

**Source (required):**
- Linear ticket ID (pattern: `[A-Z]+-\d+`, e.g., KEPLR-1578, LIN-123)
- OR Figma URL (pattern: `https://figma.com/design/...`)

**Examples (optional):**
- Extract `--examples` flag value: `widgetbook` or `none`
- If not provided, skill will ask user

## Invoke Skill

After parsing arguments, invoke the `design-implementer` skill with these parameters:

```
source: [Linear ticket ID or Figma URL]
examples: [widgetbook|none or empty if not provided]
```

Pass all parsed parameters to the skill and let it handle the full implementation workflow.

## Example Invocations

**Minimal (user will be prompted for examples):**
```
/implement-design KEPLR-1578
```

**With examples specified:**
```
/implement-design KEPLR-1578 --examples widgetbook
```

**Without examples:**
```
/implement-design KEPLR-1578 --examples none
```

**Direct Figma URL:**
```
/implement-design https://figma.com/design/abc123/file?node-id=1-2 --examples widgetbook
```

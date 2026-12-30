# Agent skills

Editable engineering and tutoring workflows for Codex and Claude Code. Each folder under [skills/](skills/) is independent. Pick the ones you need.

## Start on macOS

Open Terminal in the repository folder. Run this once to link all skills for both agents across your local projects. For one agent, replace `both` with `codex` or `claude`.

```bash
bash ./link-skills.sh --agent both
```

To preview the links first, append `--dry-run`. The script uses the Bash included with macOS and needs no administrator privileges.

## Start on Windows

Open PowerShell in this checkout. Run the following once to make all skills available in your local projects for both agents. Use just `-Agent Codex` or `-Agent Claude` for one agent.

```powershell
.\Link-Skills.ps1 -Agent Codex,Claude
```

## Try a skill

Open a new session in the project you want to work on. Type `/skills` to check discovery. Enter the prompts below **in the agent chat**. In Codex CLI or the IDE use `$`. In Claude Code use `/`.

| Task | Codex | Claude Code |
| --- | --- | --- |
| Design | `$codebase-design Compare two ways to isolate our queue retries.` | `/codebase-design Compare two ways to isolate our queue retries.` |
| Plan | `$writing-plans Plan a zero-downtime schema migration.` | `/writing-plans Plan a zero-downtime schema migration.` |
| Test | `$tdd Add idempotency to the checkout endpoint.` | `/tdd Add idempotency to the checkout endpoint.` |

To try a skill without installing it, open this checkout and ask the agent to read a specific file. For example, “Read `skills/socratic-tutor/SKILL.md` and coach me on LeetCode in Python.”

## Practice with the Socratic tutor

Both tracks live under **one command**. Include the platform in the prompt. Leave it out to study a general topic. For Claude Code, replace `$socratic-tutor` with `/socratic-tutor`.

**[LeetCode](skills/socratic-tutor/subskills/leetcode.md)** covers interview practice, data structures, reasoning about complexity and implementation.

```text
$socratic-tutor LeetCode mock interview in Python. Give me an unseen problem.
Keep the pattern hidden. Give a hint only when I ask.
```

**[Codeforces](skills/socratic-tutor/subskills/codeforces.md)** covers contest constraints, proofs, counterexamples and debugging attempts. For a specific problem, the tutor looks online for the official editorial, then a community tutorial. If neither can be verified, it works from the problem statement and your attempt. You can ask for hints without revealing the editorial.

```text
$socratic-tutor Codeforces practice in C++. I can solve 1000-rated problems.
Help me tackle a 1200-rated problem, one question at a time.
```

You can also paste a problem and your attempt. Use `hint`, `just tell me`, `show progress`, `harder` or `easier`. Ask for `save state` to get a text summary and paste it after `resume from:` next time. Progress stays in the conversation unless you save it.

## Skill catalog

| Skill | Use it to | Pinned source and license |
| --- | --- | --- |
| [technical-research](skills/technical-research/SKILL.md) | Compare versions, libraries or designs with primary sources. | [Matt Pocock](https://github.com/mattpocock/skills/tree/558baad362af1352fb24c7998d758ba15ed8d581/skills/engineering/research) · [MIT](skills/technical-research/LICENSE) |
| [grilling](skills/grilling/SKILL.md) | Challenge a proposal and find the decisions it leaves open. | [Matt Pocock](https://github.com/mattpocock/skills/tree/558baad362af1352fb24c7998d758ba15ed8d581/skills/productivity/grilling) · [MIT](skills/grilling/LICENSE) |
| [domain-modeling](skills/domain-modeling/SKILL.md) | Clarify terms, ownership and architecture decisions. | [Matt Pocock](https://github.com/mattpocock/skills/tree/558baad362af1352fb24c7998d758ba15ed8d581/skills/engineering/domain-modeling) · [MIT](skills/domain-modeling/LICENSE) |
| [codebase-design](skills/codebase-design/SKILL.md) | Compare interfaces and decide where responsibilities belong. | [Matt Pocock](https://github.com/mattpocock/skills/tree/558baad362af1352fb24c7998d758ba15ed8d581/skills/engineering/codebase-design) · [MIT](skills/codebase-design/LICENSE) |
| [prototype](skills/prototype/SKILL.md) | Build a disposable demo to test a design choice. | [Matt Pocock](https://github.com/mattpocock/skills/tree/558baad362af1352fb24c7998d758ba15ed8d581/skills/engineering/prototype) · [MIT](skills/prototype/LICENSE) |
| [writing-plans](skills/writing-plans/SKILL.md) | Break requirements into testable steps with dependencies and rollback points. | [Superpowers](https://github.com/obra/superpowers/tree/522986dabe61efd8bee711a6ffe30df679cf6195/skills/writing-plans) · [MIT](skills/writing-plans/LICENSE) |
| [tdd](skills/tdd/SKILL.md) | Implement a behavior through a failing test, a fix and a refactor. | [Matt Pocock](https://github.com/mattpocock/skills/tree/558baad362af1352fb24c7998d758ba15ed8d581/skills/engineering/tdd) · [MIT](skills/tdd/LICENSE) |
| [diagnosing-bugs](skills/diagnosing-bugs/SKILL.md) | Reproduce a failure or slowdown and isolate its cause. | [Matt Pocock](https://github.com/mattpocock/skills/tree/558baad362af1352fb24c7998d758ba15ed8d581/skills/engineering/diagnosing-bugs) · [MIT](skills/diagnosing-bugs/LICENSE) |
| [review-changes](skills/review-changes/SKILL.md) | Check a diff against the requirements and project standards. | [Matt Pocock](https://github.com/mattpocock/skills/tree/558baad362af1352fb24c7998d758ba15ed8d581/skills/engineering/code-review) · [MIT](skills/review-changes/LICENSE) |
| [receiving-code-review](skills/receiving-code-review/SKILL.md) | Evaluate review comments and verify requested fixes. | [Superpowers](https://github.com/obra/superpowers/tree/522986dabe61efd8bee711a6ffe30df679cf6195/skills/receiving-code-review) · [MIT](skills/receiving-code-review/LICENSE) |
| [verification-before-completion](skills/verification-before-completion/SKILL.md) | Check evidence before sign-off or release. | [Superpowers](https://github.com/obra/superpowers/tree/522986dabe61efd8bee711a6ffe30df679cf6195/skills/verification-before-completion) · [MIT](skills/verification-before-completion/LICENSE) |
| [socratic-tutor](skills/socratic-tutor/SKILL.md) | Learn through questions, practice and spaced review. | [Jane Street](https://github.com/janestreet/agent_skills/tree/45a7e47ad18b692e0df94df5619bc38b482f3d51/socratic-tutor) · [MIT](skills/socratic-tutor/LICENSE) |

The engineering adaptations work without an issue tracker, mandatory subagents or automatic commits. `technical-research` comes from `research`, and `review-changes` comes from `code-review` to avoid a Claude Code command collision. The tutor extends Jane Street's original with the two practice tracks. The debugging skill and its [optional Bash template](skills/diagnosing-bugs/scripts/hitl-loop.template.sh) are unchanged. Copy the template before editing it and enter only redacted observations.

## How agents find skills

The [macOS script](link-skills.sh) creates symbolic links. The [Windows script](Link-Skills.ps1) creates directory junctions. Each link points to a skill folder in this checkout, so edits here carry through. Run the setup command again after adding a new skill folder. If an update is missing, restart the agent.

| Agent | Personal location | Project location |
| --- | --- | --- |
| [Codex](https://developers.openai.com/codex/skills/) | `~/.agents/skills/` | `.agents/skills/` |
| [Claude Code](https://code.claude.com/docs/en/skills) | `~/.claude/skills/` | `.claude/skills/` |

Agents discover the skill name and use its description to match requests. Selecting a skill loads its `SKILL.md`. Supporting files are read as needed. An explicit invocation is the easiest way to choose a particular workflow. The [memory](memory/) and [permissions](permissions/) folders stay separate. Link a relevant project note in your prompt when needed.

### Other macOS setup options

Place any skill names after the options. Omit them to select all skills.

```bash
# Preview all destinations
bash ./link-skills.sh --agent both --dry-run

# Link only these skills for Codex
bash ./link-skills.sh --agent codex socratic-tutor tdd review-changes

# Limit the links to an existing project
bash ./link-skills.sh --agent claude --project "$HOME/work/api" writing-plans tdd

# Remove just those project links
bash ./link-skills.sh --agent claude --project "$HOME/work/api" --unlink writing-plans tdd

# Remove personal links for this checkout
bash ./link-skills.sh --agent both --unlink
```

### Other Windows setup options

```powershell
# Preview all destinations without writing anything
.\Link-Skills.ps1 -Agent Codex,Claude -WhatIf

# Link only these skills for Codex
.\Link-Skills.ps1 -Agent Codex -Name socratic-tutor,tdd,review-changes

# Limit the links to an existing project instead of your personal directory
.\Link-Skills.ps1 -Agent Claude -Project 'C:\work\api' -Name writing-plans,tdd

# Remove personal links for this checkout, leaving source files intact
.\Link-Skills.ps1 -Agent Codex,Claude -Unlink
```

Use the same `-Project` or `-Name` arguments with `-Unlink` to remove a particular set.

### Managing links

Unlink before moving the checkout. Both scripts stop on a name collision and leave existing files alone. Removing links keeps your source skills intact. Project links can appear in Git, so review `git status` before staging. Prefer personal links when several projects use the same skills.

## Add or update a skill

1. Review the upstream instructions, supporting files and license at a specific commit.
2. Copy only the needed files and license notice to `skills/<name>/`. Set the YAML `name` to the folder name and describe the tasks that should select it.
3. Record a pinned source link above. Keep the original import separate from your edits in Git so later comparisons are straightforward.
4. Test a matching prompt and a similar task that should leave the skill inactive. Try the edited skill on a familiar project. For upstream updates, review the diff, retain local changes and recheck the license before advancing the link.

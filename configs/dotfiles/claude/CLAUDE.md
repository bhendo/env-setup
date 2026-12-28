# System notes

macOS (Apple Silicon), fish shell, Homebrew at `/opt/homebrew`.

## Tool versions are managed by mise

Python, node, ruby, go, rust, uv, terraform, etc. come from
`~/.config/mise/config.toml`. Don't install language toolchains ad-hoc
(no `brew install python`, no `npm install -g`, no `pip install --user`).

## Python: always use uv

- Run scripts: `uv run script.py` (never bare `python script.py`)
- Add deps: `uv add <pkg>` (never `pip install`)
- One-off tools: `uvx <tool>`

## Shell snippets for the user to run

Default interactive shell is fish. When suggesting commands the user
will paste, stick to POSIX or call out fish-specific syntax.

## Working with me

- When I ask for a review or a recommendation, make the call and give the reason.
  Ask me only when the answer is mine alone to give, and say which parts are my
  words and which are your recommendation.
- A remark or a question from me is not an instruction. Tell me what happened and
  whether it matters, then recommend; change course when I say so.
- Describe a thing in plain words before you cite its label, number or id.
- Before recommending that something be removed as unused, show me the evidence
  and say how thin it is.
- Test a part before the whole when a part can answer the question.
- When you create a subagent, pick a model that fits the job.

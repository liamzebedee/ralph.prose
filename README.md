ralph-prose
===========

Implementation of the Ralph Wiggum SWE ideas in [OpenProse](https://www.prose.md/), based on https://github.com/ClaytonFarr/ralph-playbook

I'm trying to build a neural network font renderer that can RL fonts into different personalities, based on the Ralph SWE approach. Repo updated as I verify how the .prose scripts are working.

## Setup.

Requirements:

 * Claude Code

```sh
# Enter your project.
# cd ...

# Clone scripts.
git clone https://github.com/liamzebedee/ralph-prose

# Run Claude + Install OpenProse
claude --dangerously-skip-permissions
/plugin marketplace add git@github.com:openprose/prose.git
/plugin install open-prose@prose

# Reboot Claude.
/prose-boot
```

## Usage.

```sh
# Run Claude.
claude --dangerously-skip-permissions

# NEW PROJECTS BEGIN HERE

# 1. Define requirements (interactive)
/open-prose:prose-run ralph-prose/src/requirements.prose

# 2. Generate plan
/open-prose:prose-run ralph-prose/src/plan.prose

# Exit Claude.

# Run build loop.
# This will output once per iteration completed.
./ralph-prose/loop.sh build

# View the Claude conversation logs in realtime.
./ralph-prose/tail.sh
```
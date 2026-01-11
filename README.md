ralph.prose
===========

Implementation of the Ralph Wiggum SWE ideas in [OpenProse](https://www.prose.md/), based on https://github.com/ClaytonFarr/ralph-playbook

I'm trying to build a neural network font renderer that can RL fonts into different personalities, based on the Ralph SWE approach. Repo updated as I verify how the .prose scripts are working.

WIP

## Setup.

Requirements:

 * Claude Code
 * OpenProse plugin.

```sh
# Enter your project.
# cd ...

# Clone scripts.
git clone https://github.com/liamzebedee/ralph.prose

# Install OpenProse.
claude --dangerously...

/plugin marketplace add git@github.com:openprose/prose.git
/plugin install open-prose@prose

# Reboot Claude.
/prose-boot
```

## Usage.

```sh
# Run Claude.
claude --dangerously...

# For new projects, run requirements.prose, which generates specs/*.md
/open-prose:prose-run ralph.prose/requirements.prose

# WIP after here..
```
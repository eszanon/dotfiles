#!/bin/bash
set -e

# Stow dotfiles (adopt existing files into the dotfiles directory)
# stow --adopt .

# Private submodules (work/personal); non-fatal on machines without access
git -C "$(dirname "$0")" submodule update --init || echo "warn: could not init submodules"

stow .

# Agent skills -> ~/.claude/skills and ~/.agents/skills
"$(dirname "$0")/agents/link-skills.sh"

# Global agent instructions -> ~/.claude/CLAUDE.md (never over a real file)
if [ -e "$HOME/.claude/CLAUDE.md" ] && [ ! -L "$HOME/.claude/CLAUDE.md" ]; then
  echo "warn: ~/.claude/CLAUDE.md is a real file; move it to agents/AGENTS.md"
else
  mkdir -p "$HOME/.claude"
  ln -sfn "$(cd "$(dirname "$0")" && pwd)/agents/AGENTS.md" "$HOME/.claude/CLAUDE.md"
fi

# Create zsh symlinks
ln -sf $HOME/.config/zshrc/.zshrc $HOME/.zshrc
ln -sf $HOME/.config/zshrc/.zsh_profile $HOME/.zsh_profile

echo "Setup completed successfully!"

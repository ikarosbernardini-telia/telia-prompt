# telia-prompt

![prompt-example](telia-prompt.png)

A two-line, Powerline-style prompt for **bash and zsh** (Linux, macOS, WSL) in Telia Purple (`#990AE3`).

- Purple clock badge and arrows
- `user@host` badge (current user and machine)
- Current directory
- Git branch badge: **yellow** = uncommitted changes, **green** = clean

## Install

```bash
git clone https://github.com/ikarosbernardini-telia/telia-prompt.git
cd telia-prompt
./install.sh          # auto-detects bash or zsh (macOS default is zsh)
```

Then open a new terminal (or `source ~/.zshrc` / `source ~/.bashrc`; on macOS bash it's `~/.bash_profile`).
To force a shell: `./install.sh zsh` or `./install.sh bash`.

Uninstall: `./install.sh --uninstall`

## Requirements

- bash or zsh
- A [Nerd Font](https://www.nerdfonts.com/) or Powerline font in your terminal, otherwise the arrows show as boxes.
  In VS Code set `terminal.integrated.fontFamily` (e.g. `"MesloLGS NF"`).
- Truecolor terminals (e.g. VS Code, which sets `COLORTERM=truecolor`) get the exact purple; others fall back to 256-color.

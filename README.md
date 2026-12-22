<div align="center">

<img src="assets/icon.svg" alt="" width="72">

# dotfiles

A fast, lightweight setup for agentic coding.

</div>

<img src="assets/demo.gif" alt="Running three coding agents in one terminal" width="100%">

## Keys

| Key | Does |
|:---|:---|
| `h` | open Herdr |
| `cmd-p` | open a project with Claude running |
| `cmd-i` | send a saved prompt |
| `cmd-u` | next agent, blocked first |
| `ctrl-a` `d` | uncommitted changes |
| `ctrl-a` `u` | Claude usage, last 7 days |
| `ctrl-a` `t` | scratch terminal |
| `c` / `ccc` / `cx` | Claude / continue last session / Codex |

## What's inside

| Tool | Setup |
|:---|:---|
| [Herdr](config/herdr) | agent workspaces, project picker, [saved prompts](config/herdr/prompts.tsv) |
| [Claude Code and Codex](config/claude) | shared rules, settings, status line |
| [Ghostty](config/ghostty/config) | terminal, `cmd` shortcuts for Herdr |
| [zsh](zshrc) | Powerlevel10k, fzf-tab, zoxide, eza |
| [Neovim](config/nvim) | LazyVim |
| [tmux](tmux.conf) | same `ctrl-a` prefix |
| [Karabiner](config/karabiner) | keyboard remaps |

Theme: Monokai Pro Spectrum.

## Install

```sh
git clone https://github.com/byrencheema/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

- macOS only
- Set your name and email in [`gitconfig`](gitconfig)
- API keys go in `~/.zshrc.local`
- Agents skip permission prompts. Change this in [`aliases`](aliases) and [`projects`](config/herdr/bin/projects)

<details>
<summary><b>Corne v4 keymap</b></summary>

<br>

base layer:
```
 esc  q  w  e  r  t [opt]        [ctl] y  u  i  o  p  bksp
 caps a  s  d  f  g [tab]        [sft] h  j  k  l  ;  '
 shft z  x  c  v  b                    n  m  ,  .  /  del
          fn  lower  space    enter  raise  cmd
```

- lower (hold): numbers on the top row, arrows on h j k l, f = ctrl+opt for rectangle
- raise (hold): symbols
- lower + raise (hold): f1-f12 on the top row (f11 on bksp, f12 on '), rgb on the left.
  the esc position is QK_BOOT, which reboots the board into flashing mode
- fn sends f18, and karabiner turns that into the mac fn/globe key
- caps is escape on tap and control on hold, via karabiner

karabiner ignores the corne by default because it reports as a keyboard and a mouse, so
`karabiner.json` has a device entry that turns it on.

back up or restore the keymap (close vial first):
```
cd ~/dotfiles/config/corne
uv run corne.py dump
uv run corne.py restore
```

</details>

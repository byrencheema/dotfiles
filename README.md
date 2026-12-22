<div align="center">

# dotfiles

**my macOS dev environment**

![macOS](https://img.shields.io/badge/macOS-2D2A2E?style=flat-square&logo=apple&logoColor=FCFCFA) ![Ghostty](https://img.shields.io/badge/Ghostty-2D2A2E?style=flat-square&logo=ghostty&logoColor=78DCE8) ![Zsh](https://img.shields.io/badge/Zsh-2D2A2E?style=flat-square&logo=zsh&logoColor=A9DC76) ![Neovim](https://img.shields.io/badge/Neovim-2D2A2E?style=flat-square&logo=neovim&logoColor=A9DC76) ![Claude](https://img.shields.io/badge/Claude_Code-2D2A2E?style=flat-square&logo=claude&logoColor=FC9867)

</div>

## Setup

| Part | What I use |
|---|---|
| **Terminal** | [Ghostty](https://ghostty.org) |
| **Shell** | zsh, with fuzzy tab completion, autosuggestions and syntax highlighting |
| **Agent workspace** | [Herdr](https://herdr.dev) |
| **Prompt** | [Powerlevel10k](https://github.com/romkatv/powerlevel10k) |
| **Editor** | Neovim with [LazyVim](https://www.lazyvim.org) |
| **Theme** | Monokai Pro Spectrum |
| **Font** | Google Sans Code, with JetBrains Mono Nerd Font for icons |
| **AI agents** | Claude Code and Codex, sharing one set of rules |
| **Windows** | Rectangle |
| **Keyboard** | Corne v4, with Karabiner |

## Install

```sh
git clone https://github.com/byrencheema/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The script installs everything in the [Brewfile](Brewfile), Claude Code and Powerlevel10k, then links each config into place. Open a new terminal when it finishes.

> [!IMPORTANT]
> Change the name and email in `gitconfig` if you are not me. `config/claude/settings.json` holds my own Claude Code settings, so read it before you use it.

## Layout

```
dotfiles
├── install.sh           installs apps and links configs
├── Brewfile             apps and command line tools
├── zshrc                shell
├── aliases              shortcuts
├── p10k.zsh             prompt
├── gitconfig
├── gitignore_global
├── tmux.conf
└── config
    ├── claude           agent rules, settings, statusline, unslop skill
    ├── corne            keymap backup
    ├── ghostty
    ├── herdr            agent workspace, project picker, quick prompts
    ├── karabiner
    └── nvim
```

## Shortcuts

| Alias | Runs |
|---|---|
| `c` | `claude --dangerously-skip-permissions` |
| `ccc` | same, and continues the last session |
| `cx` | `codex --yolo` |
| `h` | `herdr` |
| `vim` | `nvim` |
| `cd name` | jump to any folder you have been in, from anywhere |
| `l` `ll` `la` | `ls` variants, with icons and git status |
| `lt` | folder tree, two levels |
| `..` `...` `....` | up one, two or three folders |
| `mkcd` | make a folder and enter it |

<details>
<summary><b>Git aliases</b></summary>

<br>

| Alias | Runs |
|---|---|
| `gst` | `git status` |
| `gss` | `git status --short` |
| `ga` | `git add` |
| `gaa` | `git add --all` |
| `gc` | `git commit --verbose` |
| `gca` | `git commit --verbose --all` |
| `gcam` | `git commit --all --message` |
| `gswm` | `git switch main` |
| `gco` | `git checkout` |
| `gcb` | `git checkout -b` |
| `gcm` | `git checkout $(git_main_branch)` |
| `gb` | `git branch` |
| `gba` | `git branch --all` |
| `gbd` | `git branch --delete` |
| `gbD` | `git branch --delete --force` |
| `gp` | `git push` |
| `gpf!` | `git push --force` |
| `gpsup` | `git push --set-upstream origin $(git_current_branch)` |
| `gl` | `git pull` |
| `gpr` | `git pull --rebase` |
| `gf` | `git fetch` |
| `gfa` | `git fetch --all --prune` |
| `gd` | `git diff` |
| `gds` | `git diff --staged` |
| `glog` | `git log --oneline --decorate --graph` |
| `glo` | `git log --oneline --decorate` |
| `gm` | `git merge` |
| `grb` | `git rebase` |
| `grbi` | `git rebase --interactive` |
| `grbc` | `git rebase --continue` |
| `grba` | `git rebase --abort` |
| `grh` | `git reset` |
| `grhh` | `git reset --hard` |
| `grs` | `git restore` |
| `gcp` | `git cherry-pick` |
| `gsta` | `git stash` |
| `gstp` | `git stash pop` |
| `gstd` | `git stash drop` |
| `gstl` | `git stash list` |

</details>

### Herdr

The prefix is `ctrl-a`, same as tmux.

| Keys | Does |
|---|---|
| `cmd-p` or prefix `f` | open a project with Claude running, most recent first |
| `cmd-i` or prefix `i` | send a saved prompt with one key, from [`prompts.tsv`](config/herdr/prompts.tsv) |
| `cmd-u` or prefix `a` | next agent, the ones that need you first |
| prefix `d` | see uncommitted changes |
| prefix `u` | Claude usage for the last week |
| prefix `t` | scratch terminal |
| prefix `q` | leave, everything keeps running |

**tmux:** the prefix is `ctrl-a`. Split with `|` and `-`, move between panes with `option` + arrows.

**Caps lock:** escape on tap, control on hold.

## Secrets

API keys and machine-specific settings go in `~/.zshrc.local`. `zshrc` loads it, and git never sees it.

```sh
export GEMINI_API_KEY=...
```

## Corne v4

A split keyboard running Vial firmware. The keymap lives on the board, so it works on any computer. Vial is only needed to edit it.

<details>
<summary><b>Keymap, backup and restore</b></summary>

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

<div align="center">

<img src="assets/icon.svg" alt="" width="88">

# dotfiles

Coding is starting to feel less like typing and more like keeping an eye on a few agents.<br>
The funny part is that the bottleneck becomes noticing which one is stuck.<br>
This setup shows which one, and gets you there in one key.

<img src="assets/demo.gif" alt="Running three coding agents in one terminal" width="100%">

<br><br>

| Key | Does |
|:---|:---|
| `cmd-p` | open a project with Claude running |
| `cmd-i` | send a saved prompt |
| `cmd-u` | jump to whichever agent is stuck |
| `ctrl-a` `d` | see what changed |

</div>

## Install

```sh
git clone https://github.com/byrencheema/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

macOS only. Put your own name in `gitconfig` first. Note that agents skip permission prompts here, which is fast but a bit yolo. To turn prompts back on, edit [`aliases`](aliases) and [`projects`](config/herdr/bin/projects).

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

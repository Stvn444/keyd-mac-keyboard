# Mac-style keyboard for Ubuntu

A [keyd](https://github.com/rvaiya/keyd) config that makes the keyboard on Ubuntu (GNOME, Wayland) work like a Mac's: Cmd + C copies, Cmd + Tab switches apps, Option + arrows jumps by word, and so on.

Tested on a MacBook Pro (14,1, 2017) with Ubuntu 24.04 and GNOME 46, using keyd v2.6.0.

> **No sound on your MacBook?** See [macbook-audio-fix](https://github.com/Stvn444/macbook-audio-fix) for the speaker fix on the same machine.

## Shortcuts

| Keys | Does |
|---|---|
| Cmd + C / V / X | Copy / paste / cut (works in the terminal too) |
| Cmd + any other key | Same as Ctrl + that key: undo, save, new tab, close tab, select all, find, … |
| Cmd + Q | Quit app |
| Cmd + Tab | Switch apps |
| Cmd + \` | Switch windows of the same app |
| Cmd + Space | Search (like Spotlight) |
| Cmd + H | Hide window |
| Cmd + ← / → | Start / end of line |
| Cmd + ↑ / ↓ | Top / bottom of document |
| Cmd + Backspace | Delete to start of line |
| Option + ← / → | Move by word |
| Option + Backspace / Delete | Delete by word |
| Cmd (tap alone) | Open the Activities overview |
| Ctrl + C in the terminal | Still stops a running command |

## Install

```bash
./install.sh
```

Or by hand:

```bash
git clone https://github.com/rvaiya/keyd
cd keyd && make && sudo make install
sudo cp default.conf /etc/keyd/default.conf
sudo systemctl enable --now keyd
```

## Change a shortcut

Edit `/etc/keyd/default.conf`, then run:

```bash
sudo keyd reload
```

## Emergency stop / uninstall

- Press **Backspace + Escape + Enter** together to stop keyd immediately.
- Turn it off for good: `sudo systemctl disable --now keyd`

# TermDial tutorial

Takes about five minutes. You only need a Linux PC and a terminal.

1. [Install it](#1-install-it)
2. [Run your first app](#2-run-your-first-app)
3. [Search](#3-search)
4. [Skip the list](#4-skip-the-list)
5. [Add your own app](#5-add-your-own-app)
6. [Pin your favorites](#6-pin-your-favorites)
7. [Hide what you don't use](#7-hide-what-you-dont-use)
8. [Fix problems](#8-fix-problems)

## 1. Install it

You need `git` to download it. On Arch:

```bash
sudo pacman -S --needed git
```

Now download TermDial and install it:

```bash
git clone https://github.com/litt1earchboy/termdial
cd termdial
bash install.sh
```

It may ask this:

```
Your shell can't see /home/you/.local/bin yet. Add it to /home/you/.bashrc? [y/N]
```

Type `y` and press Enter. Then close the terminal and open a new one.

## 2. Run your first app

```bash
apps
```

You get a list of the terminal apps you have, each with a number. Type a number
and press Enter. If you have fastfetch, it is number 1.

List looks empty? Install something to try:

```bash
sudo pacman -S fastfetch btop cmatrix
```

New apps show up by themselves the next time you type `apps`.

To leave without running anything, press Enter.

## 3. Search

Type a word instead of a number. This finds everything to do with music:

```
> Number to run, word to search, Enter to quit: music
```

Then type the number of the one you want.

## 4. Skip the list

If you already know what you want, put it after `apps`:

```bash
apps 1
apps btop
apps nvim notes.txt
```

## 5. Add your own app

The easy way is to let it ask you:

```bash
apps add
```

```
Name (one word, like mygame): mygame
Command that starts it: python3 ~/games/mygame.py
What is it? (optional): My first game
```

Now `apps mygame` works from any folder, and it is in the list under **My apps**.

If the script is in the folder you are in, this is faster:

```bash
apps add ./mygame.py
```

Does your game load pictures or sounds from its own folder? Then go to that
folder as part of the command:

```bash
apps add mygame "cd ~/games/mygame && python3 mygame.py" "My first game"
```

To take it out again:

```bash
apps remove mygame
```

That only removes it from the list. Your file is not deleted.

## 6. Pin your favorites

Numbers can move when you install new apps. Pinned apps sit at the top in the
order you pinned them, so their numbers stay put:

```bash
apps pin btop
apps pin cava
```

With fastfetch as 1, btop is now 2 and cava is 3. Undo it with `apps unpin btop`.

## 7. Hide what you don't use

```bash
apps hide top
```

Bring it back with `apps unhide top`. Type `apps hide` on its own to see what
you have hidden.

## 8. Fix problems

**`apps: command not found`**
Open a new terminal. Still not working? On bash or zsh, run this and try again:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

If that fixes it, run `bash install.sh` again and answer `y`, so it stays fixed.

**`apps` opens something else**
You have another `apps` command or alias. Type `termdial` instead, it does the
same thing.

**An app I have isn't in the list**
TermDial doesn't know that one yet. Add it with `apps add`.

**The list only shows names**
Your terminal window is too small for the full list. Make it bigger, or type
`apps list`.

**I want to start over**
This deletes your added apps, pins and hidden apps:

```bash
rm -r ~/.config/termdial
```

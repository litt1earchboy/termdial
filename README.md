# TermDial

Type `apps`, pick a number, and that terminal app opens.

![The TermDial menu](docs/upload-7ed34df453710f22.png)

You install fastfetch, btop, cava, yazi and twenty other things, then forget
what half of them are called. TermDial finds the terminal apps on your PC and
puts them in one numbered list.

- Knows over 130 terminal apps and only shows the ones you have
- Add your own scripts and games with `apps add`
- Pin your favorites to the top so their numbers stay the same
- Uses your terminal's own colors, so it matches your rice
- One bash file, no sudo, runs on any Linux distro

## Install

```bash
git clone https://github.com/litt1earchboy/termdial
cd termdial
bash install.sh
```

Then type:

```bash
apps
```

If it says `command not found`, open a new terminal and try again.

## Use it

| Type this | What happens |
| --- | --- |
| `apps` | Show the list and pick one |
| `apps 1` | Run number 1 right away |
| `apps btop` | Run an app by name |
| `apps add` | Add your own app |
| `apps pin btop` | Keep an app at the top |
| `apps hide top` | Take an app off the list |
| `apps help` | Show every command |

In the list you can also type a word, like `music`, to search.

New to this? The [tutorial](TUTORIAL.md) goes through everything step by step.

## Update

```bash
cd termdial
git pull
bash install.sh
```

## Uninstall

```bash
cd termdial
bash install.sh --uninstall
```

## An app is missing?

Add it for yourself with `apps add`. To add it for everyone, put a line in the
`known_apps` list near the top of the [`apps`](apps) file and send a pull
request, or open an issue with the app's name.

## License

[MIT](LICENSE)

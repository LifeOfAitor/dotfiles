# micro

The easy editor: you just type, with no modes to learn like in vim. The shortcuts are the ones every program uses, the mouse works, and the main ones are always on screen at the bottom (`^S` means `Ctrl+S`).

It's the default editor (`$EDITOR`): `Enter` in yazi, `git commit` and `zshconfig` all open it. For a `git commit`, type the message, then `Ctrl+S` and `Ctrl+Q`.

```bash
micro file.txt            # open (or create) a file
micro file.txt:42         # open it at line 42
micro one.txt two.txt     # several, each in its own tab
```

Lost? `Esc` cancels whatever is half done, `Ctrl+G` opens the help and `Ctrl+Q` quits. If something isn't saved, it asks (`y` save, `n` discard, `Esc` keep editing).

**They use `Ctrl`, not `Cmd`**, on a Mac too.

## The basics

| Shortcut | What it does |
|---|---|
| `Ctrl+S` | Save |
| `Ctrl+Q` | Quit (or close the tab) |
| `Ctrl+Z` / `Ctrl+Y` | Undo / redo (it remembers, even after closing the file) |
| `Ctrl+C` / `Ctrl+X` / `Ctrl+V` | Copy / cut / paste. With nothing selected, the whole line |
| `Ctrl+A` | Select all |
| `Ctrl+O` | Open another file |

## Search

| Shortcut | What it does |
|---|---|
| `Ctrl+F` | Search. `Enter` confirms |
| `Ctrl+N` / `Ctrl+P` | Next / previous |
| `Ctrl+R` | Replace (*this config*): type `old new`, and it asks for each one (`y` / `n`) |
| `Ctrl+L` | Go to a line |

Quote anything with spaces: `'hello world' bye`. To replace them all without asking: `Ctrl+E`, then `replaceall old new`.

## Edit faster

| Shortcut | What it does |
|---|---|
| `Ctrl+D` | Duplicate the line or the selection |
| `Ctrl+K` | Cut the whole line |
| `Ctrl+U` | Comment / uncomment (*this config*) |
| `Alt+↑` / `Alt+↓` | Move the line up / down |
| `Tab` / `Shift+Tab` | With several lines selected, indent / unindent |
| `Shift+arrows` | Select (or drag with the mouse) |
| `Ctrl+↑` / `Ctrl+↓` | Go to the top / bottom of the file |

## Tabs and splits

| Shortcut | What it does |
|---|---|
| `Ctrl+T` | New tab (click to switch between them) |
| `Ctrl+E`, then `vsplit file` | Open a file side by side |
| `Ctrl+W` | Go to the other split |

## The command bar (`Ctrl+E`)

| Command | What it does |
|---|---|
| `help` | Help (`help keybindings` for every shortcut) |
| `set softwrap off` | Change a setting |
| `set colorscheme` + `Tab` | Try other themes |
| `reload` | Reload the config |

## Watch out for `Alt` on a Mac

On macOS, `Alt` (Option) plus a letter types a symbol, so shortcuts like `Alt+N` (multiple cursors) don't get through. With the arrows they do. That's why replace and comment use `Ctrl` here. On Linux and WSL they all work.

## This config (`.config/micro/`)

- **`settings.json`**: Catppuccin Frappé, shortcuts on screen, wrapped long lines, git marks in the margin, remembers where you were and what you can undo, and 2-space indents (4 in Python, tabs in Go and Makefiles).
- **`bindings.json`**: `Ctrl+R` and `Ctrl+U`. By default they hide the line numbers and record macros.

When you change something with `set`, micro saves it to `settings.json`, which is in the repo: `pushdf` takes it to your other machines.

Reference: <https://micro-editor.github.io>, and `Ctrl+G` inside micro.

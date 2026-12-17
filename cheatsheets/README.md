# Cheatsheets

Short, practical guides for the tools in this setup. neovim, docker, cliamp and txoko are optional extras: see the `Brewfile`. Read them from the terminal: `cheat` opens this index and `cheat tmux` opens the tmux one. Part of the name is enough (`cheat eza`), and `Tab` completes it. Inside, `/` searches and `q` quits.

Each one follows the same shape: what it is, how to start, a table of keys and commands, and a real example.

## Tools

| Tool | What it's for | Cheatsheet |
|---|---|---|
| tmux | Sessions, windows and panes that survive closing the terminal | [tmux.md](tmux.md) |
| yazi | File manager in the terminal (`y`) | [yazi.md](yazi.md) |
| fzf | Fuzzy finder: history, files, any list | [fzf.md](fzf.md) |
| zoxide | A smarter `cd` (`z`, `zi`) | [zoxide.md](zoxide.md) |
| zsh | The aliases, line-editing shortcuts and git aliases | [zsh.md](zsh.md) |
| kitty | The terminal: tabs, splits, kittens | [kitty.md](kitty.md) |
| micro | The editor: easy, no modes, `Ctrl+S` saves | [micro.md](micro.md) |
| neovim | The powerful editor: the basics of vim | [neovim.md](neovim.md) |
| ripgrep / fd | Search inside files / search for files | [ripgrep-fd.md](ripgrep-fd.md) |
| jq | Read and transform JSON | [jq.md](jq.md) |
| bat / eza | `cat` with colours / `ls` with icons | [bat-eza.md](bat-eza.md) |
| gh | GitHub from the terminal | [gh.md](gh.md) |
| htop | Process monitor | [htop.md](htop.md) |
| docker | Containers | [docker.md](docker.md) |
| cliamp | Music in the terminal: YouTube, radio, podcasts, local files | [cliamp.md](cliamp.md) |
| txoko | A bonsai that grows with your commits, pomodoros and screen time | [txoko.md](txoko.md) |

## Work on their own (nothing to learn)

- **zsh-autosuggestions**, **fast-syntax-highlighting**, **Powerlevel10k**: you see them as you type.
- **tree**: `tree` or `tree -L 2` (or `ls -T`).
- **fastfetch**: system info next to an ASCII bonsai, shown when a terminal opens. It adapts to the window: big bonsai, small bonsai, info only, or nothing if there is no room.
- **git**: the usual (its aliases are in [zsh.md](zsh.md)).

## Dependencies (here for something else)

- **yazi previews**: `poppler`, `resvg`, `sevenzip`, and `rust` to build `mdv`. Optional: `ffmpeg` (video) and `imagemagick` (HEIC, JPEG XL, fonts).

## Keeping this up to date

When you install something new, add it to the `Brewfile` (`pushdf` reminds you if you forget) and, if it's worth it, write a cheatsheet here with the same structure.

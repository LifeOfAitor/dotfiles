<a id="top"></a>

<div align="center">

<img src="assets/banner.svg" alt="~/.dotfiles" width="100%">

<br>

<a href="#install"><img src="https://img.shields.io/badge/macOS-ready-8caaee?style=for-the-badge&logo=apple&logoColor=c6d0f5&labelColor=303446" alt="macOS"></a>
<a href="#install"><img src="https://img.shields.io/badge/Linux-ready-a6d189?style=for-the-badge&logo=linux&logoColor=c6d0f5&labelColor=303446" alt="Linux"></a>
<a href="#install"><img src="https://img.shields.io/badge/WSL-ready-81c8be?style=for-the-badge&labelColor=303446" alt="WSL"></a>
<a href="https://github.com/catppuccin/catppuccin"><img src="https://img.shields.io/badge/Catppuccin-Frapp%C3%A9-ca9ee6?style=for-the-badge&labelColor=303446" alt="Catppuccin Frappé"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-f4b8e4?style=for-the-badge&labelColor=303446" alt="MIT license"></a>

<h3>
  <a href="#install">Install</a>
  <span> · </span>
  <a href="#inside">What's inside</a>
  <span> · </span>
  <a href="#cheat-codes">Cheat codes</a>
  <span> · </span>
  <a href="#make-it-yours">Make it yours</a>
  <span> · </span>
  <a href="cheatsheets/README.md">Cheatsheets</a>
</h3>

<br>

<img src="assets/terminal.svg" alt="kitty running tmux, fastfetch with an ASCII bonsai, and the Powerlevel10k prompt" width="100%">

<br>
<br>

<p>
  <b>kitty</b> · <b>zsh</b> + <b>powerlevel10k</b> · <b>tmux</b> · <b>yazi</b> · <b>fzf</b> · <b>zoxide</b> · <b>micro</b>
  <br>
  <sub>one palette · one command · zero secrets</sub>
</p>

</div>

<br>

## Highlights

<table>
<tr>
<td width="50%" valign="top">

### One theme, everywhere
Catppuccin Frappé in kitty, tmux, yazi, micro and bat, with a Nerd Font so every icon just shows up.

</td>
<td width="50%" valign="top">

### A shell that helps you
Grey autosuggestions from your history, live syntax highlighting, fuzzy `Ctrl+R`, and `z` to jump anywhere.

</td>
</tr>
<tr>
<td width="50%" valign="top">

### A file manager in the terminal
yazi previews images, PDFs, archives and rendered Markdown, with git status next to every file. Video is one `brew install ffmpeg` away.

</td>
<td width="50%" valign="top">

### tmux that feels obvious
`|` and `-` split, the mouse works, vim keys copy to your clipboard, and the bar lives on top.

</td>
</tr>
<tr>
<td width="50%" valign="top">

### Cheatsheets built in
Every tool comes with a one-page guide. Type `cheat` and you're never lost.

</td>
<td width="50%" valign="top">

### Safe by design
Re-run the installer as often as you like. Anything in the way gets backed up, never deleted, and your secrets stay in `*.local` files that git ignores.

</td>
</tr>
</table>

<br>

<a id="install"></a>

## Install

> [!NOTE]
> Works on **macOS**, **Ubuntu/Debian** and **WSL**. All you need is `git` and `curl` (`sudo apt install git curl`). On other distros, the installer tells you which packages to add with your own package manager.

```bash
git clone https://github.com/LifeOfAitor/dotfiles.git ~/dotfiles && ~/dotfiles/install.sh
```

That's it. Open a new terminal (or run `exec zsh`) and you're home. It asks for your password a couple of times, for `apt`, Homebrew and your default shell.

> [!IMPORTANT]
> **On WSL** there's one more step: the font and the colors live in Windows Terminal. It takes two minutes, see [`windows-terminal/`](windows-terminal/README.md).

> [!TIP]
> **Fork it first** and clone your fork. Then `pushdf` sends your tweaks to your own copy, and `pulldf` brings them to your other machines.

<details>
<summary><b>What does <code>install.sh</code> actually do?</b></summary>
<br>

| Step | What happens |
|:---:|---|
| 1 | On Linux and WSL, installs the basics with `apt` (`zsh`, `build-essential`, `curl`…) |
| 2 | Installs **Homebrew** if it's missing |
| 3 | Installs the **essentials**, only what these configs need, one by one. If one fails, it warns you and carries on |
| 4 | Installs **kitty** (not on WSL) and builds `mdv` for yazi's Markdown preview |
| 5 | Installs **Oh My Zsh**, **Powerlevel10k** and the zsh plugins |
| 6 | Installs the **Nerd Fonts** the configs use: Meslo, JetBrainsMono and the symbols font (not on WSL) |
| 7 | **Symlinks** every config into `$HOME`, backing up what was there to `~/.dotfiles-backup/<date>/` |
| 8 | Enables the repo's **git hooks**, so each `git pull` re-applies everything, and installs the **yazi** plugins |
| 9 | Asks for your **git name and email** (saved in `~/.gitconfig.local`) and makes **zsh** your default shell |
| 10 | Sums up anything that failed and what's left to do |

Every step skips what's already done, so it's safe to run again.

**Just the symlinks?** `./install.sh --links`
**Want a preview first?** `./scripts/link.sh -n` prints what it would change and changes nothing.

</details>

<details>
<summary><b>After installing</b></summary>
<br>

```bash
gh auth login                 # let git push to GitHub through the gh CLI
p10k configure                # optional: design your own prompt
```

</details>

<br>

<a id="inside"></a>

## What's inside

```text
~/dotfiles
├── .zshrc                 zsh + Oh My Zsh + p10k, fzf, zoxide, eza, the `y` function
├── .p10k.zsh              Powerlevel10k prompt
├── .gitconfig             rebase on pull, gh credentials, includes ~/.gitconfig.local
├── .vimrc                 a tiny fallback for plain Vim
├── .hushlogin             an empty file that hides "Last login"
├── .config/
│   ├── kitty/             frosted glass, cursor trail, rounded tabs, iTerm-style splits
│   ├── tmux/              mouse, easy splits, vi copy mode, Catppuccin status bar
│   ├── yazi/              only what differs from the defaults, plus four plugins
│   ├── micro/             an easy editor, with its shortcuts always on screen
│   ├── fastfetch/         system info next to an ASCII bonsai that fits the window
│   └── htop/              process monitor layout
├── install.sh             the one command: essentials, configs and fonts
├── Brewfile               the full list, optional extras included
├── scripts/
│   ├── link.sh            symlinks with backups (and a dry-run mode)
│   ├── update_dotfiles.sh `pushdf`
│   └── install-nerd-fonts.sh
├── tests/                 `link_test.sh` tries link.sh in a temporary home
├── .github/workflows/     CI: lints the scripts, tests the symlinks, looks for secrets
├── windows-terminal/      Catppuccin theme and font steps for WSL
├── .githooks/             re-apply the dotfiles after every pull
└── cheatsheets/           a one-page guide for every tool
```

<details>
<summary><b>Essentials and extras</b></summary>
<br>

`install.sh` installs the **essentials**:

| Category | Packages |
|---|---|
| **Shell & terminal** | `eza` `bat` `fzf` `zoxide` `fastfetch` `tmux` `htop` `kitty` |
| **Development** | `git` `gh` `micro` `ripgrep` `fd` `jq` |
| **yazi + previews** | `yazi` `poppler` `resvg` `sevenzip` `rust` |

The **extras** are up to you. They're in the [`Brewfile`](Brewfile): install one with `brew install <package>`, or everything with `brew bundle --file=~/dotfiles/Brewfile`.

| Category | Packages |
|---|---|
| **More yazi previews** | `ffmpeg` for video · `imagemagick` for HEIC, JPEG XL and fonts |
| **Handy** | `tree` · `neovim`, if you'd rather have a modal editor |
| **Just for fun** | [`cliamp`](https://github.com/bjarneo/cliamp) music in the terminal · [`txoko`](https://github.com/LifeOfAitor/txoko) a bonsai that grows while you work |
| **macOS apps** | `orbstack` |

</details>

<br>

<a id="cheat-codes"></a>

## Cheat codes

The ones you'll use every day. Each tool has a full guide in [`cheatsheets/`](cheatsheets/README.md).

| Keys | What they do |
|---|---|
| <kbd>→</kbd> | Accept the grey autosuggestion |
| <kbd>Ctrl</kbd> + <kbd>R</kbd> | Fuzzy-search your command history |
| <kbd>Ctrl</kbd> + <kbd>T</kbd> | Fuzzy-pick files and paste their paths |
| `z proj` · `zi` | Jump to a folder you've visited before |
| `y` | Open yazi; quit, and your shell stays where you were |
| `cheat` · `cheat tmux` | Open the cheatsheet index · a tool's cheatsheet |

<details>
<summary><b>tmux</b> · prefix is <kbd>Ctrl</kbd> + <kbd>b</kbd></summary>
<br>

| Keys | What they do |
|---|---|
| <kbd>prefix</kbd> <kbd>\|</kbd> · <kbd>prefix</kbd> <kbd>-</kbd> | Split right · split down (in the current folder) |
| <kbd>prefix</kbd> <kbd>z</kbd> | Zoom the pane to the full window and back |
| <kbd>prefix</kbd> <kbd>d</kbd> | Detach: walk away while everything keeps running |
| <kbd>prefix</kbd> <kbd>[</kbd> then <kbd>v</kbd> … <kbd>y</kbd> | Select with vim keys and copy to the clipboard |
| <kbd>prefix</kbd> <kbd>r</kbd> | Reload the config |

[Full tmux cheatsheet →](cheatsheets/tmux.md)

</details>

<details>
<summary><b>yazi</b> · open with <code>y</code></summary>
<br>

| Keys | What they do |
|---|---|
| <kbd>h</kbd> <kbd>j</kbd> <kbd>k</kbd> <kbd>l</kbd> | Move around |
| <kbd>T</kbd> | Maximise or restore the preview |
| <kbd>Z</kbd> · <kbd>z</kbd> | Jump with zoxide · find with fzf |
| <kbd>Space</kbd> <kbd>y</kbd> <kbd>p</kbd> | Select, copy, paste |
| <kbd>s</kbd> · <kbd>S</kbd> | Search by name (fd) · by content (ripgrep) |
| <kbd>q</kbd> | Quit and `cd` there |

[Full yazi cheatsheet →](cheatsheets/yazi.md)

</details>

<details>
<summary><b>kitty</b></summary>
<br>

| Keys | What they do |
|---|---|
| <kbd>Ctrl</kbd> <kbd>Shift</kbd> <kbd>T</kbd> | New tab |
| <kbd>Cmd</kbd> <kbd>D</kbd> · <kbd>Cmd</kbd> <kbd>Shift</kbd> <kbd>D</kbd> | Split right · split below (macOS) |
| <kbd>Cmd</kbd> <kbd>Alt</kbd> <kbd>arrows</kbd> | Move between splits (macOS) |
| <kbd>Ctrl</kbd> <kbd>Shift</kbd> <kbd>Enter</kbd> | New split, on any system |
| <kbd>Ctrl</kbd> <kbd>Shift</kbd> <kbd>←</kbd> <kbd>→</kbd> | Previous / next tab |
| <kbd>Ctrl</kbd> <kbd>Shift</kbd> <kbd>Z</kbd> <kbd>X</kbd> | Jump between prompts |
| <kbd>Ctrl</kbd> <kbd>Shift</kbd> <kbd>G</kbd> | Open the last command's output in a pager |

[Full kitty cheatsheet →](cheatsheets/kitty.md)

</details>

<details>
<summary><b>All cheatsheets</b></summary>
<br>

[tmux](cheatsheets/tmux.md) ·
[yazi](cheatsheets/yazi.md) ·
[fzf](cheatsheets/fzf.md) ·
[zoxide](cheatsheets/zoxide.md) ·
[zsh](cheatsheets/zsh.md) ·
[kitty](cheatsheets/kitty.md) ·
[micro](cheatsheets/micro.md) ·
[neovim](cheatsheets/neovim.md) ·
[ripgrep & fd](cheatsheets/ripgrep-fd.md) ·
[jq](cheatsheets/jq.md) ·
[bat & eza](cheatsheets/bat-eza.md) ·
[gh](cheatsheets/gh.md) ·
[htop](cheatsheets/htop.md) ·
[docker](cheatsheets/docker.md) ·
[cliamp](cheatsheets/cliamp.md) ·
[txoko](cheatsheets/txoko.md)

</details>

<br>

## Sync across machines

```mermaid
flowchart LR
    A["laptop"] -- "pushdf" --> R[("your fork")]
    R -- "pulldf" --> B["desktop"]
    B -. "post-merge hook" .-> H["relink · yazi plugins · what changed"]
```

- **`pushdf`** pulls first (with rebase, so it never overwrites another machine), warns about Homebrew packages missing from the `Brewfile`, shows the diff and asks for a commit message. Press Enter to use the date, or Ctrl+C to cancel.
- **`pulldf`** pulls, then the hook re-links new configs, installs new yazi plugins, and tells you when `install.sh`, the `Brewfile` or `.zshrc` changed.
- **New config?** Drop it in the repo and add one line to `LINKS` in [`scripts/link.sh`](scripts/link.sh).
- **New package?** Add it to the [`Brewfile`](Brewfile), inside `if OS.mac?` if it's macOS-only. If a config needs it to work, add it to `ESSENTIALS` in [`install.sh`](install.sh) too.

<br>

<a id="make-it-yours"></a>

## Make it yours

Anything that belongs to one machine lives in files that git ignores, so your secrets never end up in a commit:

| File | Loaded by | Put here |
|---|---|---|
| `~/.zshrc.local` | the end of `.zshrc` | Paths, aliases, API keys, work stuff |
| `~/.gitconfig.local` | `[include]` in `.gitconfig` | Your name and email, signing keys |

| Want to change… | Do this |
|---|---|
| The kitty theme | `kitten themes`. For tmux and yazi, edit the colours in `.config/tmux/tmux.conf` and `.config/yazi/theme.toml` |
| The prompt | `p10k configure` |
| The font | `font_family` in `.config/kitty/kitty.conf`, plus `./scripts/install-nerd-fonts.sh` for 50+ Nerd Fonts |
| The ASCII bonsai | `.config/fastfetch/bonsai.txt`, and `bonsai-small.txt` for small splits. Prefer a cat? `config.jsonc`, next to it, tells you how to switch |
| What gets installed | `ESSENTIALS` and `CASKS`, at the top of `install.sh` |

<details>
<summary><b>The palette</b></summary>
<br>

| | Name | Hex | Used for |
|:---:|---|---|---|
| <img src="https://img.shields.io/badge/-%20-303446?style=flat-square" alt=""> | Base | `#303446` | backgrounds |
| <img src="https://img.shields.io/badge/-%20-c6d0f5?style=flat-square" alt=""> | Text | `#c6d0f5` | foreground |
| <img src="https://img.shields.io/badge/-%20-8caaee?style=flat-square" alt=""> | Blue | `#8caaee` | tmux session, active borders, paths |
| <img src="https://img.shields.io/badge/-%20-ca9ee6?style=flat-square" alt=""> | Mauve | `#ca9ee6` | current tmux window |
| <img src="https://img.shields.io/badge/-%20-f4b8e4?style=flat-square" alt=""> | Pink | `#f4b8e4` | magenta in kitty and Windows Terminal |
| <img src="https://img.shields.io/badge/-%20-a6d189?style=flat-square" alt=""> | Green | `#a6d189` | git status, the prompt |
| <img src="https://img.shields.io/badge/-%20-e5c890?style=flat-square" alt=""> | Yellow | `#e5c890` | tmux messages |

</details>

<br>

## FAQ

<details>
<summary><b>Will this overwrite my current config?</b></summary>
<br>
No. Before linking, anything already in the way is moved to <code>~/.dotfiles-backup/&lt;date&gt;/</code>. Nothing is ever deleted. Run <code>./scripts/link.sh -n</code> to see exactly what would change.
</details>

<details>
<summary><b>I'd rather use Neovim</b></summary>
<br>
Install it with <code>brew install neovim</code> and add <code>export EDITOR='nvim'</code> to <code>~/.zshrc.local</code>. Its config isn't included, because it's a personal thing: bring your own in <code>~/.config/nvim</code>, or start from <a href="https://github.com/nvim-lua/kickstart.nvim">kickstart.nvim</a>.
</details>

<details>
<summary><b>The icons show up as boxes.</b></summary>
<br>
Your terminal isn't using a Nerd Font. In kitty this is already set up. On WSL, follow <a href="windows-terminal/README.md">these steps</a>. In another terminal, pick <b>MesloLGL Nerd Font</b> in its settings.
</details>

<details>
<summary><b>Why symlinks instead of copies?</b></summary>
<br>
Edit a file in <code>~/dotfiles</code> and the change is live at once (and the other way round), so the repo is always the truth.
</details>

<details>
<summary><b>Why is the yazi config so small?</b></summary>
<br>
On purpose. It keeps only what differs from yazi's defaults, so it doesn't break when yazi changes its config format.
</details>

<br>

## Credits

Standing on the shoulders of
[Catppuccin](https://github.com/catppuccin) ·
[Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh) ·
[Powerlevel10k](https://github.com/romkatv/powerlevel10k) ·
[kitty](https://github.com/kovidgoyal/kitty) ·
[yazi](https://github.com/sxyazi/yazi) and [its plugins](https://github.com/yazi-rs/plugins) ·
[mdv-previewer](https://github.com/WhoSowSee/mdv-previewer) ·
[fastfetch](https://github.com/fastfetch-cli/fastfetch) ·
[Nerd Fonts](https://github.com/ryanoasis/nerd-fonts)

<br>

<div align="center">

<sub>Released under the <a href="LICENSE">MIT license</a>. Fork it, break it, make it yours.</sub>

<br>

<a href="#top"><img src="https://img.shields.io/badge/back%20to%20top-%E2%86%91-ca9ee6?style=for-the-badge&labelColor=303446" alt="Back to top"></a>

</div>

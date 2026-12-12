# Windows Terminal (for WSL)

On WSL, **Windows Terminal** draws the text, not Linux. So the font and the colors are set in Windows, once per machine. Without the font, the icons in the prompt, `eza` and yazi show up as boxes.

## 1. The font (Meslo Nerd Font)

1. Download <https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Meslo.zip>.
2. Unzip it, select every `.ttf`, right-click and choose **Install for all users**.

## 2. The colors and the font in your Ubuntu profile

Open Windows Terminal → **Settings** (`Ctrl+,`) → **Open JSON file**, at the bottom left.

1. Paste the contents of [`catppuccin-frappe.json`](catppuccin-frappe.json) into the `"schemes"` list:

   ```jsonc
   "schemes": [
       { "name": "Catppuccin Frappe", "background": "#303446", ... }
   ],
   ```

2. Find the Ubuntu profile in `"profiles"` → `"list"` and add these two lines:

   ```jsonc
   {
       "name": "Ubuntu",
       ...
       "colorScheme": "Catppuccin Frappe",
       "font": { "face": "MesloLGL Nerd Font", "size": 12 }
   }
   ```

3. Save. Windows Terminal picks it up right away.

Optional: under **Settings → Startup**, make Ubuntu the default profile so it opens straight away.

The colors are [Catppuccin](https://github.com/catppuccin/windows-terminal) Frappé, the same as in kitty, tmux and yazi.

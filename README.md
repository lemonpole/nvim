# Dependencies

- [Prettier](https://prettier.io/) or [Oxc Ecosystem](https://oxc.rs/)
- [SQL Formatter](https://github.com/sql-formatter-org/sql-formatter)
- [`stylua`](https://github.com/JohnnyMorganz/StyLua)
- [`fzf`](https://github.com/junegunn/fzf)
- [`shfmt`](https://github.com/patrickvane/shfmt)
- [`ripgrep`](https://github.com/BurntSushi/ripgrep)
- [`xmllint`](http://xmlsoft.org/sources/win32/)
- [Nerd Fonts](https://www.nerdfonts.com/)
- [Node Version Manager](https://github.com/nvm-sh/nvm)

# Getting Started

## macOS

- [`pyenv`](https://github.com/pyenv/pyenv)

## Windows

- [MSYS2](https://www.msys2.org/)
- [`pyenv-win`](https://github.com/pyenv-win/pyenv-win)

### `lemminx`

If running Windows ARM64 (Parallels, MacOS), `lemminx` must be installed manually using mason:

```bash
:MasonInstall --target=win_x64 lemminx
```

### `xmllint`

Download the following from [http://xmlsoft.org/sources/win32](http://xmlsoft.org/sources/win32).

- `iconv`
- `libxml2`
- `libxmlsec`
- `zlib`

Extract into `%LOCALAPPDATA%/libxml2` and add it to `PATH`.

```bash
Invoke-WebRequest -Uri http://xmlsoft.org/sources/win32/libxml2-2.7.8.win32.zip -OutFile ~/Downloads/libxml2-2.7.8.win32.zip
Invoke-WebRequest -Uri http://xmlsoft.org/sources/win32/iconv-1.9.2.win32.zip -OutFile ~/Downloads/iconv-1.9.2.win32.zip
Invoke-WebRequest -Uri http://xmlsoft.org/sources/win32/libxmlsec-1.2.18.win32.zip -OutFile ~/Downloads/libxmlsec-1.2.18.win32.zip
Invoke-WebRequest -Uri http://xmlsoft.org/sources/win32/zlib-1.2.5.win32.zip -OutFile ~/Downloads/zlib-1.2.5.win32.zip

Expand-Archive -LiteralPath ~/Downloads/libxml2-2.7.8.win32.zip -DestinationPath ~/Downloads/libxml2-2.7.8.win32.zip.out
Expand-Archive -LiteralPath ~/Downloads/iconv-1.9.2.win32.zip -DestinationPath ~/Downloads/iconv-1.9.2.win32.zip.out
Expand-Archive -LiteralPath ~/Downloads/libxmlsec-1.2.18.win32.zip -DestinationPath ~/Downloads/libxmlsec-1.2.18.win32.zip.out
Expand-Archive -LiteralPath ~/Downloads/zlib-1.2.5.win32.zip -DestinationPath ~/Downloads/zlib-1.2.5.win32.zip.out

mkdir $env:LOCALAPPDATA/libxml2
mv ~/Downloads/libxml2-2.7.8.win32.zip.out/**/bin/* $env:LOCALAPPDATA/libxml2/
mv ~/Downloads/iconv-1.9.2.win32.zip.out/**/bin/* $env:LOCALAPPDATA/libxml2/
mv ~/Downloads/libxmlsec-1.2.18.win32.zip.out/**/bin/* $env:LOCALAPPDATA/libxml2/
mv ~/Downloads/zlib-1.2.5.win32.zip.out/**/bin/* $env:LOCALAPPDATA/libxml2/

[Environment]::SetEnvironmentVariable('Path', [Environment]::GetEnvironmentVariable('Path', 'User') + ";$env:LOCALAPPDATA\libxml2", 'User')
```

# Keyboard Shortcuts

> [!TIP]
> Refer to [`lua/keymaps.lua`](./lua/keymaps.lua) for the complete list of keyboard shortcuts.

| Command          | Keybinding   | Mode   |
| ---------------- | ------------ | ------ |
| `FzfLua files`   | `<leader>ff` | Normal |
| `FzfLua buffers` | `<leader>fb` | Normal |
| `Neogit`         | `<leader>gg` | Normal |

# Recipes

## Using Netrw

Moving and copying files follow the same workflow.

1. Hover over the target file and press `mf`.
2. Hover over the target directory and press `mt`.
3. Go back into the target file's directory and press `mc` or `mm`.

## Global Search and Replace

This one is a bit trickier as all paths must ultimately use Vim's [quickfix list](https://neovim.io/doc/user/quickfix/).

1. Run `:FzfLua live_grep` and type in the search query.
2. Press `tab` to mark files for addition to the quickfix list.
3. Press `Alt-q` to send marked files to the quickfix list.
4. Run `:copen` to inspect the quickfix list.
5. Run `:cfdo %s/<search>/<replace>/gc`.
6. Run `:cfdo update` to apply changes.

Using Vim's `:grep` directly, the workflow is slightly different.

1. Run `:grep <search>`.
2. Run `:cfdo %//<replace>/gc`.

## Autofix Diagnoastic Errors

1. Put the cursor over the diagnostic error.
2. `gra`
3. Select `1` to fix the current error.
4. Select `2` to fix all errors.

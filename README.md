# nvim-config
Tired of re-typing my init.lua file

Last updated: December 25, 2026. The new config is Omarchy inspired.

## Install what it needs (apt)

```bash
sudo apt update && sudo apt install -y git curl unzip build-essential ripgrep fd-find wl-clipboard xclip nodejs npm python3-venv gh
```

Install these separately: Neovim 0.11.2 or newer (apt's version is often too old) and a [Nerd Font](https://www.nerdfonts.com) for the icons. The plugins install themselves the first time Neovim starts.

## Space Engineers (C#) setup

This branch (`space-engineers`) adds C# autocomplete through roslyn.nvim (`lua/plugins/roslyn.lua`).
Tested on Pop!_OS 24.04, 12-25-2026: Neovim 0.13.0, .NET SDK 10.0.116, roslyn-language-server 5.13.0.
roslyn.nvim needs Neovim 0.12 or newer.

**1. Neovim (latest release, no sudo).** `~/.local/bin` must come before `/usr/bin` on PATH.

```bash
cd /tmp && curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
rm -rf ~/.local/opt/nvim && mkdir -p ~/.local/opt ~/.local/bin
tar -xzf /tmp/nvim-linux-x86_64.tar.gz -C ~/.local/opt && mv ~/.local/opt/nvim-linux-x86_64 ~/.local/opt/nvim
ln -sf ~/.local/opt/nvim/bin/nvim ~/.local/bin/nvim && hash -r && nvim --version | head -1
```

**2. .NET SDK (C# compiler, runs the language server)**

```bash
sudo apt update && sudo apt install -y dotnet-sdk-10.0
```

**3. Roslyn language server**

```bash
dotnet tool install -g roslyn-language-server --prerelease
```

To update it later, run the same command with `update` in place of `install`. The apt package adds `~/.dotnet/tools` to PATH
through `/etc/profile.d`, which only applies after you log out and back in. Until then:

```bash
export PATH="$PATH:$HOME/.dotnet/tools"
```

**4. This config, on this branch**

```bash
git -C ~/.config/nvim switch space-engineers
nvim --headless "+Lazy! install" +qa
```

**Check:** open a `.cs` file inside a folder with a `.csproj` (e.g. `~/Repos/spaceengineers-scripts/scripts/Hello.cs`).
`:checkhealth vim.lsp` should list `roslyn`. Type `Runtime.` inside `Main` and `UpdateFrequency` shows up.
The first open takes a few seconds while Roslyn loads the project.

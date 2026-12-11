# neovim-setup

My personal Neovim config: One Dark theme, LSP with autocompletion, format on save, fuzzy finding, and a file tree. Language support for TypeScript/JavaScript, Python, Lua, Go and Rust. Feel free to clone it and use it.

## Requirements

- **Neovim 0.11+** (uses the built-in `vim.lsp.config` / `vim.lsp.enable` API; tested on 0.13)
- **git**, **make** and a **C compiler** (to build telescope-fzf-native, LuaSnip and treesitter parsers)
- A **[Nerd Font](https://www.nerdfonts.com/)** set in your terminal, for icons (I use MesloLGS NF)
- **[ripgrep](https://github.com/BurntSushi/ripgrep)** for live grep in Telescope
- **Node.js** for the TypeScript and ESLint tooling
- **Go** for gopls and the Go formatters
- **Rust via rustup**, with `rustup component add rust-analyzer` (rust-analyzer is not installed by Mason)

## Install

```sh
# back up any existing config first
mv ~/.config/nvim ~/.config/nvim.bak

git clone https://github.com/rogedev/neovim-setup ~/.config/nvim
nvim
```

On the first start, [packer.nvim](https://github.com/wbthomason/packer.nvim) installs itself and then all plugins. Restart Neovim once it finishes. Mason then installs the language servers and formatters in the background (see `:Mason`).

`init.lua` sets Python and Ruby provider paths that point at my machine. Change them to your own, or remove those two lines if you don't use Python or Ruby plugins.

## Layout

```
├── init.lua                  -- entry point: loads everything below in order
└── lua
    ├── plugins-setup.lua     -- plugin list (packer)
    ├── core
    │   ├── options.lua       -- editor options
    │   ├── keymaps.lua       -- general and plugin keymaps
    │   └── colorscheme.lua   -- One Dark
    └── plugins
        ├── comment.lua
        ├── crates.lua        -- Cargo.toml versions and features
        ├── lualine.lua       -- status line
        ├── nvim-cmp.lua      -- autocompletion and snippets
        ├── nvim-tree.lua     -- file explorer
        ├── telescope.lua     -- fuzzy finder
        ├── treesitter.lua    -- syntax highlighting
        └── lsp
            ├── mason.lua     -- installs servers, formatters and linters
            ├── lspconfig.lua -- language servers and LSP keymaps
            ├── lspsaga.lua   -- LSP UI
            └── null-ls.lua   -- formatters and linters (none-ls)
```

To add a plugin, add a `use(...)` line in `lua/plugins-setup.lua` and save the file; packer syncs automatically. Put its settings in a new file under `lua/plugins/` and `require` it from `init.lua`.

## Languages

| Language | Language server | Formatting / linting |
| --- | --- | --- |
| TypeScript / JavaScript | ts_ls | prettier, eslint_d |
| Python | pyright | |
| Lua | lua_ls | stylua |
| Go | gopls | gofumpt, goimports-reviser, golines |
| Rust | rust-analyzer (via rustaceanvim) | rustfmt; crates.nvim for `Cargo.toml` |

Files are formatted automatically on save. Treesitter installs parsers for these languages plus HTML, CSS, JSON, YAML, TOML, Markdown, Bash and Dockerfile, and installs others when you open a new file type.

## Theme

The colorscheme is [onedark.nvim](https://github.com/navarasu/onedark.nvim) (`dark` style). To make the terminal match, I use these lines in my Ghostty config:

```
theme = Atom One Dark
background = #282c34
```

Ghostty's Atom One Dark has a slightly darker background than onedark.nvim, so the `background` line makes them identical.

## Keymaps

The leader key is **Space**.

### General

| Keys | Action |
| --- | --- |
| `jk` | Exit insert mode |
| `<leader>nh` | Clear search highlights |
| `x` | Delete a character without copying it |
| `<leader>+` / `<leader>-` | Increment / decrement number |
| `<leader>sv` / `<leader>sh` | Split window vertically / horizontally |
| `<leader>se` | Make splits equal size |
| `<leader>sx` | Close current split |
| `<leader>sm` | Maximize / restore current split |
| `<leader>to` / `<leader>tx` | Open / close tab |
| `<leader>tn` / `<leader>tp` | Next / previous tab |
| `<leader>e` | Toggle file explorer |

### Telescope

| Keys | Action |
| --- | --- |
| `<leader>ff` | Find files |
| `<leader>fs` | Search text as you type |
| `<leader>fc` | Search the word under the cursor |
| `<leader>fb` | List open buffers |
| `<leader>fh` | Search help |
| `<leader>gc` / `<leader>gfc` | Git commits (all / current file) |
| `<leader>gb` | Git branches |
| `<leader>gs` | Git status with diff preview |

### LSP

| Keys | Action |
| --- | --- |
| `gd` / `gD` | Go to definition / declaration |
| `gi` | Go to implementation |
| `gf` | Find definition and references |
| `K` | Hover documentation |
| `<leader>ca` | Code actions |
| `<leader>rn` | Rename symbol |
| `<leader>d` / `<leader>D` | Diagnostics at cursor / for line |
| `[d` / `]d` | Previous / next diagnostic |
| `<leader>o` | Toggle outline |
| `<leader>fr` | Format file |
| `<leader>rs` | Restart language server |

### Rust (in `.rs` files)

| Keys | Action |
| --- | --- |
| `<leader>rr` | Pick something to run (binary, test, example) |
| `<leader>rt` | Pick a test to run |
| `<leader>re` | Explain the error under the cursor |
| `<leader>rm` | Expand the macro under the cursor |
| `<leader>rc` | Open `Cargo.toml` |

`K` and `<leader>ca` use rust-analyzer's richer versions in Rust files.

### Completion (insert mode)

| Keys | Action |
| --- | --- |
| `<C-j>` / `<C-k>` | Next / previous suggestion |
| `<C-Space>` | Show suggestions |
| `<CR>` | Accept suggestion |
| `<C-e>` | Close suggestions |
| `<C-f>` / `<C-b>` | Scroll documentation |

Plus [vim-surround](https://github.com/tpope/vim-surround) (`ys`, `cs`, `ds`), [ReplaceWithRegister](https://github.com/inkarkat/vim-ReplaceWithRegister) (`gr` + motion) and [Comment.nvim](https://github.com/numToStr/Comment.nvim) (`gcc`, `gc` + motion).

## Notes

- packer.nvim is no longer maintained. `plugins-setup.lua` includes a small fix so it keeps working on Neovim 0.13, which removed a function packer relies on. Moving to [lazy.nvim](https://github.com/folke/lazy.nvim) is the long-term fix.
- WakaTime tracks coding time. Remove `wakatime/vim-wakatime` from the plugin list if you don't use it.

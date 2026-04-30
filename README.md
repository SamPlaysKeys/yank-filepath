
# yank-filepath

Yank the absolute path of the current file in Neovim.

`yank-filepath` provides a small Lua function that copies the full path of the current buffer, including the filename, so you can paste it into a terminal, browser, commit message, or another editor.

## Features

- Yanks the full absolute path of the current file.
- Includes the filename.
- Works well with lazy-loaded keymaps.
- Small Lua API with no required dependencies.

## Examples
<img width="829" height="630" alt="yank-filepath-example" src="https://github.com/user-attachments/assets/96254402-7243-49cd-96f5-9eeddd0f36d2" />

## Requirements

- Neovim with Lua support. Neovim exposes Lua modules through `require(...)`, which is the standard way plugins provide functions.
- Clipboard support is recommended if you want to copy to the system clipboard using the `+` register.

## Installation

### lazy.nvim
<details>
<summary>Instructions:</summary>
  
`lazy.nvim` plugin specs commonly use a `keys` field so mappings can trigger lazy-loading, and plugin specs are usually returned from Lua modules with `return { ... }`.

```lua
return {
  {
    "samplayskeys/yank-filepath",
    keys = {
      {
        "<leader>yp",
        function()
          require("yank_filepath").yank_filepath()
        end,
        desc = "Yank current file path",
      },
    },
  },
}
```
</details>

### packer.nvim

<details>
<summary>Instructions:</summary>
  
`packer.nvim` plugin definitions are added inside `startup(function(use) ... end)` blocks using `use` declarations.

```lua
require("packer").startup(function(use)
  use({
    "samplayskeys/yank-filepath",
    config = function()
      vim.keymap.set("n", "<leader>yp", function()
        require("yank_filepath").yank_filepath()
      end, { desc = "Yank current file path" })
    end,
  })
end)
```
</details>

### vim-plug

<details>
<summary>Instructions:</summary>
  
```vim
Plug 'samplayskeys/yank-filepath'
```

Then add a mapping in your Neovim config:

```lua
vim.keymap.set("n", "<leader>yp", function()
  require("yank_filepath").yank_filepath()
end, { desc = "Yank current file path" })
```
</details>

### mini.deps

<details>
<summary>Instructions:</summary>
  
`mini.deps` adds plugins with `MiniDeps.add()` using a `source` field for the repository.

```lua
local add = MiniDeps.add

add({ source = "samplayskeys/yank-filepath" })

vim.keymap.set("n", "<leader>yp", function()
  require("yank_filepath").yank_filepath()
end, { desc = "Yank current file path" })
```
</details>

### Native packages

<details>
<summary>Instructions:</summary>
  
Neovim's built-in package system can load plugins from `pack/*/start`, and newer package-management guidance around built-in package workflows uses GitHub-style repository sources as the plugin reference.

```bash
git clone https://github.com/samplayskeys/yank-filepath \
  ~/.local/share/nvim/site/pack/plugins/start/yank-filepath
```

Then add your mapping:

```lua
vim.keymap.set("n", "<leader>yp", function()
  require("yank_filepath").yank_filepath()
end, { desc = "Yank current file path" })
```
</details>

## Usage

Call the exported Lua function from a mapping, command, or your own config. The plugin uses `vim.api.nvim_buf_get_name(0)` to read the current buffer's filename, which returns the current buffer name and is suitable for getting the full file path.

### Using the Command

The plugin provides a `:YankFilepath` command when you call `setup()`. Add this to your config:

```lua
require("yank_filepath").setup()
```

Then you can run:

```vim
:YankFilepath
```

### Using setup() with a Keymap

You can also configure a keymap through `setup()`:

```lua
require("yank_filepath").setup({
  keymap = "<leader>yp",
})
```

This registers both the `:YankFilepath` command and the specified keymap.

### Calling the Function Directly

If you prefer not to use `setup()`, you can call the function directly:

```lua
require("yank_filepath").yank_filepath()
```


## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

# Seamless Neovim ↔ Supacode split navigation

Supacode renders terminal splits as Ghostty surfaces. A common power-user setup
is to move between Neovim splits **and** terminal splits with one set of keys
(`Ctrl-h/j/k/l`), the way [`vim-tmux-navigator`] and [`smart-splits.nvim`] work
under tmux.

The missing piece used to be the boundary crossing: when Neovim can't move
further in a direction, something has to take over and move focus into the
adjacent Supacode split. The CLI exposes exactly that:

```
supacode surface navigate <left|right|up|down|previous|next>
```

`navigate` (alias `nav`) moves focus to the adjacent surface relative to the
currently focused one, reusing the same split-focus logic as Supacode's in-app
keybindings. Run inside a Supacode terminal it resolves the worktree, tab, and
source surface from `$SUPACODE_WORKTREE_ID` / `$SUPACODE_TAB_ID` /
`$SUPACODE_SURFACE_ID` automatically; pass `-w` / `-t` / `-s` to override.

## Wiring `smart-splits.nvim`

`smart-splits.nvim` exposes an `at_edge` callback that fires when a move can't
go further inside Neovim. Hand that case off to Supacode:

```lua
require("smart-splits").setup({
  -- When a directional move hits the edge of the Neovim layout, ask Supacode
  -- to move focus into the adjacent terminal split instead of wrapping.
  at_edge = function(ctx)
    -- ctx.dir is one of "left" | "right" | "up" | "down".
    vim.system({ "supacode", "surface", "navigate", ctx.dir })
  end,
})
```

Then bind the movement keys to `smart-splits` as usual:

```lua
vim.keymap.set("n", "<C-h>", require("smart-splits").move_cursor_left)
vim.keymap.set("n", "<C-j>", require("smart-splits").move_cursor_down)
vim.keymap.set("n", "<C-k>", require("smart-splits").move_cursor_up)
vim.keymap.set("n", "<C-l>", require("smart-splits").move_cursor_right)
```

With that in place, `Ctrl-h/j/k/l` moves between Neovim windows until you reach
an edge, then continues into the surrounding Supacode splits — no `is_vim` check
required, because Neovim drives the handoff.

[`vim-tmux-navigator`]: https://github.com/christoomey/vim-tmux-navigator
[`smart-splits.nvim`]: https://github.com/mrjones2014/smart-splits.nvim

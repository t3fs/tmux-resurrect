# Save per-pane directory stack

By default, tmux-resurrect saves one `pane_current_path` per pane. It can also
save a best-effort directory stack per pane in an extra pane field.

Default strategy is `none` (disabled).

## Strategy: `runtime` (accurate `dirs` stack)

To save the real shell directory stack, set:

```bash
set -g @resurrect-save-dir-stack-strategy 'runtime'
```

Capture happens at save time (`prefix + Ctrl-s`).
When you press save (`prefix + Ctrl-s`), tmux-resurrect captures `dirs -p`
directly from each `bash` / `zsh` pane and writes temporary runtime files under
`<resurrect_dir>/dir_stack_runtime/`. Those snapshots are then embedded into the
save file.

No shell prompt hook is required.

If you want custom capture behavior, define `__resurrect_capture_dir_stack` in
your shell. tmux-resurrect will call it first and fallback to plain `dirs -p`
when not present.

When restoring, tmux-resurrect reconstructs saved stack entries for `bash`
panes using `popd -n` + `pushd -n` replay, while keeping the pane's current
directory as saved by `pane_current_path`.

For `zsh` panes, restore currently uses best-effort `pushd -n` replay.

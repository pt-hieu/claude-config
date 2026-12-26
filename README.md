# claude-config

My [Claude Code](https://code.claude.com/docs) configuration, kept in `~/.claude`.

- `CLAUDE.md`: global instructions for every project
- `settings.json`: model, permissions, hooks, and plugins
- `keybindings.json`: keyboard shortcuts
- `output-styles/`: how Claude writes its replies
- `statusline.sh`: status line with directory, branch, model, and token count
- `scripts/`: helpers the hooks call
- `skills/`: local skills

These are personal settings, including auto mode with some permission prompts skipped. Read `settings.json` before you copy it.

## License

[MIT](LICENSE), except `skills/rex`, which the Rex CLI installs and which keeps its own terms.

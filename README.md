# claude-code-usage-bar

Claude Code 的自訂 statusline 腳本：在原始 status bar 輸出後附加**縮短後的當前工作目錄**。

## 功能

- `$HOME` 自動縮寫為 `~`
- 路徑深度超過 2 層時顯示 `.../parent/base`
- 隱藏寵物圖示 (`--hide-pet`)

## 相依

- `claude-statusbar` CLI（可用 `uv tool install claude-statusbar` 安裝）
- `jq`
- Claude Code

## 安裝

```bash
git clone https://github.com/kavin314/claude-code-usage-bar.git
chmod +x claude-code-usage-bar/statusline-cwd.sh
```

若 `claude-statusbar` 安裝路徑不是 `~/.local/share/uv/tools/claude-statusbar/bin/claude-statusbar`，請修改 `statusline-cwd.sh` 第 4 行的 `CLAUDE_STATUSBAR` 變數。

## 設定

在 `~/.claude/settings.json` 加入：

```json
{
  "statusLine": {
    "type": "command",
    "command": "/absolute/path/to/statusline-cwd.sh",
    "padding": 0
  }
}
```

## 輸出範例

```
<status bar 原始輸出> | ~/github/claude-code-usage-bar
```

## License

MIT

# orca (Claude Code plugin)

Claude Code の起動時に、Orca の中で動いているかどうかを 1 文で伝えるプラグイン。Claude が、Orca の中では Orca のスキルを入口に使い、Orca の外では頼まれない限り使わないようにする。

| 起動した場所 | 伝えること |
|---|---|
| Orca の端末、チャット | Orca の中にいること、Orca のバージョン、Orca のスキルが入口になること |
| Orca の外 | Orca の中ではないこと、Orca のスキルは Orca を名指しされたときだけ使うこと |
| どちらか判断できない場所 | 何も伝えない |

Orca の使い方は、このプラグインには入っていない。Orca が配るスキルに任せる。[スキルの更新も Orca が行う](https://github.com/stablyai/orca/blob/HEAD/docs/site/content/docs/cli/skills.mdx)。

## インストール

```
/plugin marketplace add KusatakeDotDev/Orca-Claude-Plugins
/plugin install orca@orca-claude-plugins
```

Orca のスキルがまだ無ければ、あわせて入れる。

```
orca skills install --skill orca-cli --skill orchestration
```

`~/.claude/settings.json` の `skillOverrides` で Orca のスキルを `"off"` にしていると、Orca の中でも使われない。使うスキルは `"on"` にする。

## 必要なもの

- `bash`（Windows では Git Bash）

## 開発

案内の文は `hooks/orca-context.sh` にある。コマンド名やガイドの内容は、Orca の更新で古くなるので書かない。

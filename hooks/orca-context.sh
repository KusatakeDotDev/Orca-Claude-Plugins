#!/usr/bin/env bash
# Claude Code の SessionStart フック。Orca の中にいるかどうかだけを、1 文の事実として context に入れる。
# 使い方、コマンド名、スキル名、ガイドの大きさは書かない。Orca の更新で古くなるため。
# 使い方の正本は、Orca が入れて更新するスキルと、そのスキルが取り出す orca skills get のガイド。

inside() {
  echo "This session is running inside Orca ${ORCA_APP_VERSION:-(version unknown)}. The installed Orca skills are the entry point for work involving worktrees, terminals, other agents, or the browser; each one loads the guide that matches this Orca version."
  exit 0
}

# Orca のスキルは Orca の外でも "handoff" などの言葉で選ばれ、ほかの道具のスキルと競合する。
outside() {
  echo "This session is not running inside Orca. Orca's skills apply here only when the user names Orca."
  exit 0
}

# VS Code の Claude は、Orca の端末から VS Code を開くと Orca の変数を引き継ぐ。Orca 自身のフックも除いている。
[ "${CLAUDE_CODE_ENTRYPOINT:-}" = claude-vscode ] && outside

# Orca のチャット。端末を持たないので、Orca はペインの変数を消して、代わりにこれらを入れる。
[ -n "${ORCA_AGENT_SESSION_ID:-}${ORCA_STRUCTURED_SESSION:-}" ] && inside

# Orca の端末。ORCA_AGENT_PANE は ORCA_PANE_KEY の別名で、Claude Code が KEY を含む変数を消しても残る。
[ -n "${ORCA_PANE_KEY:-}${ORCA_AGENT_PANE:-}" ] || outside

# ペインの変数が、起動元から引き継いだだけかもしれない場合。中とも外とも言えないので、何も伝えない。
# CLAUDE_JOB_DIR は Claude Code のバックグラウンドセッション、HC_TERMINAL_ID は Herdr の端末。
[ -n "${CLAUDE_JOB_DIR:-}${HC_TERMINAL_ID:-}" ] && exit 0

inside

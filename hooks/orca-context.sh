#!/usr/bin/env bash
# Claude Code の SessionStart フック。Orca の中にいるかどうかだけを、1 文の事実として context に入れる。
# 目印は Orca 自身のフック（~/.orca/agent-hooks/claude-hook-impl.cmd）と同じ ORCA_PANE_KEY / ORCA_AGENT_PANE。
# 使い方、コマンド名、スキル名、ガイドの大きさは書かない。Orca の更新で古くなるため。
# 使い方の正本は、Orca が入れて更新するスキルと、そのスキルが取り出す orca skills get のガイド。
if [ -n "${ORCA_PANE_KEY:-${ORCA_AGENT_PANE:-}}" ]; then
  echo "This session is running inside Orca ${ORCA_APP_VERSION:-(version unknown)}. The installed Orca skills are the entry point for work involving worktrees, terminals, other agents, or the browser; each one loads the guide that matches this Orca version."
else
  # Orca のスキルは Orca の外でも "handoff" などの言葉で選ばれ、Herdr など別の端末のスキルと競合する。
  echo "This session is not running inside Orca. Orca's worktrees, terminals, and worker agents apply here only when the user names Orca."
fi

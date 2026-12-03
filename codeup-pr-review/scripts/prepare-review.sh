#!/usr/bin/env bash
# Prepare a read-only review checkout and diff without replacing existing worktrees.
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "用法: $0 <源分支名> [基线分支]" >&2
  exit 1
fi
BRANCH="$1"
BASE="${2:-}"
if [ -z "$BASE" ]; then
  case "$BRANCH" in
    hotfix/*) BASE="master" ;;
    *) BASE="develop" ;;
  esac
fi
for REF in "$BRANCH" "$BASE"; do
  case "$REF" in
    -*|HEAD) echo "请提供远端分支名: $REF" >&2; exit 1 ;;
  esac
  git check-ref-format "refs/heads/$REF" >/dev/null || {
    echo "无效分支名: $REF" >&2
    exit 1
  }
done

git rev-parse --show-toplevel >/dev/null
REFSPECS=("+refs/heads/$BRANCH:refs/remotes/origin/$BRANCH")
if [ "$BASE" != "$BRANCH" ]; then
  REFSPECS+=("+refs/heads/$BASE:refs/remotes/origin/$BASE")
fi
git fetch --no-tags origin "${REFSPECS[@]}"

REVIEW_DIR="$(mktemp -d "${TMPDIR:-/tmp}/codeup-review.XXXXXXXX")"
WORKTREE_DIR="$REVIEW_DIR/worktree"
DIFF_FILE="$REVIEW_DIR/review.diff"
FILES_FILE="$REVIEW_DIR/changed-files.txt"
git worktree add --detach "$WORKTREE_DIR" "refs/remotes/origin/$BRANCH"
git -C "$WORKTREE_DIR" --no-pager diff --no-ext-diff \
  "refs/remotes/origin/$BASE...refs/remotes/origin/$BRANCH" > "$DIFF_FILE"
git -C "$WORKTREE_DIR" --no-pager diff --no-ext-diff --name-status \
  "refs/remotes/origin/$BASE...refs/remotes/origin/$BRANCH" > "$FILES_FILE"

printf 'BRANCH=%s\nBASE=%s\nREVIEW_DIR=%s\nWORKTREE=%s\nDIFF_FILE=%s\nFILES_FILE=%s\n' \
  "$BRANCH" "$BASE" "$REVIEW_DIR" "$WORKTREE_DIR" "$DIFF_FILE" "$FILES_FILE"
printf '评审结束后先确认该工作树没有需保留的改动，再运行: git worktree remove "%s"\n' "$WORKTREE_DIR"

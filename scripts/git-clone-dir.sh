git-clone-dir() {
  local repo_url="$1"
  local target_dir="$2"
  local local_name="${3:-$(basename "${repo_url%.git}")}"
  local branch="${4:-main}"

  if [[ -z "$repo_url" || -z "$target_dir" ]]; then
    echo "Usage: git-clone-dir <repo-url> <folder-path> [local-name] [branch]"
    return 1
  fi

  git clone --depth=1 --filter=blob:none --no-checkout --branch "$branch" "$repo_url" "$local_name" &&
  git -C "$local_name" sparse-checkout set --cone "$target_dir" &&
  git -C "$local_name" checkout "$branch"
}

# Authenticate Nix's GitHub API requests with the gh CLI token so shared egress
# IPs don't hit the rate limitation for anonymous users.
if command_exists gh; then
  _gh_token="$(gh auth token 2>/dev/null)"
  if [[ -n "$_gh_token" ]]; then
    export NIX_CONFIG="access-tokens = github.com=$_gh_token"
  fi
  unset _gh_token
fi

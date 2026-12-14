#!/bin/sh
set -eu

python --version
git --version
python -m pip install --no-cache-dir requests beautifulsoup4 pandas lxml
python update_tickers.py

git config --local user.name "buildkite[bot]"
git config --local user.email "buildkite[bot]@users.noreply.github.com"
git add -- tickers.json

if git diff --cached --quiet -- tickers.json; then
  echo "No changes to commit"
else
  git commit --allow-empty -m "chore: auto-update tickers.json ($(date +%Y-%m-%d))"
  git config --local credential.helper ""
  git config --local --add credential.helper '!f() { printf "username=x-access-token\npassword=%s\n" "$GITHUB_TOKEN"; }; f'
  git config --local url."https://github.com/".insteadOf "git@github.com:"
  git config --local --add url."https://github.com/".insteadOf "ssh://git@github.com/"
  git push origin "HEAD:$BUILDKITE_BRANCH"
fi

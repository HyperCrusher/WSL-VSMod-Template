#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

dotnet.exe run --project ./CakeBuild/CakeBuild.csproj
[ "${1:-}" = "run" ] || exit 0
rm -f Releases/*.zip   # see the first caveat

vs_win="$(cmd.exe /c 'echo %VINTAGE_STORY%' 2>/dev/null | tr -d '\r')"
[ "$vs_win" != "%VINTAGE_STORY%" ] || { echo "VINTAGE_STORY not set on Windows" >&2; exit 1; }

exec "$(wslpath -u "$vs_win")/Vintagestory.exe" \
  --tracelog --addModPath "$(wslpath -w "$PWD/Releases")"

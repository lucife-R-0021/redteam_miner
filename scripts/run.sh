#!/usr/bin/env bash
set -euo pipefail


## --- Base --- ##
_SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]:-"$0"}")" >/dev/null 2>&1 && pwd -P)"
_PROJECT_DIR="$(cd "${_SCRIPT_DIR}/.." >/dev/null 2>&1 && pwd)"
cd "${_PROJECT_DIR}" || exit 2


# shellcheck disable=SC1091
if [ -f .env ]; then
	set -a
	# shellcheck disable=SC1091
	. .env
	set +a
fi


if [ -f "${_PROJECT_DIR}/venv/bin/python" ]; then
	_PYTHON="${_PROJECT_DIR}/venv/bin/python"
elif command -v python >/dev/null 2>&1; then
	_PYTHON="python"
elif command -v python3 >/dev/null 2>&1; then
	_PYTHON="python3"
else
	echo "[ERROR]: Not found 'python' command, please install it first!" >&2
	exit 1
fi
## --- Base --- ##


## --- Main --- ##
main()
{
	echo "[INFO]: Starting agent miner..."
	"${_PYTHON}" -u -m src.miner || exit 2

	echo "[OK]: Done."
	exit 0
}

main
## --- Main --- ##

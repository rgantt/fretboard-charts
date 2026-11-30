#!/usr/bin/env bash
# The repository's gate: install the requirements and run the test suite.
set -euo pipefail
cd "$(dirname "$0")"

pip install --root-user-action=ignore -q -r requirements.txt

deselect=()
if [[ -f tests/known_red.txt ]]; then
    while IFS= read -r id || [[ -n $id ]]; do
        [[ $id =~ ^[[:space:]]*(#|$) ]] && continue
        deselect+=(--deselect "$id")
    done < tests/known_red.txt
fi

exec python -m pytest tests/ -q -p no:cacheprovider "${deselect[@]}"

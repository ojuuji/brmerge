#! /bin/bash

set -eu

cd "$(dirname "$(readlink -f "$BASH_SOURCE")")"
DB_DIR="../../tables"

"${DB_DIR}/download.sh"

for sql in *.sql; do
	json="$(basename "$sql" .sql).json"
	if [[ ! -e "$json" || "$json" -nt .last-modified ]]; then
		echo ":: generating $json ..."
		sqlite3 "${DB_DIR}/rb.db" < "$sql" > "$json"
	else
		echo ":: skipped generating $json (up to date)"
	fi
done

touch .last-modified

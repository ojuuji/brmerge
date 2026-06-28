#! /bin/bash

set -eu

cd "$(dirname "$(readlink -f "$BASH_SOURCE")")"

tables/download.sh

TS="$(git log -1 --format="%at" .)"
TS2="$(sqlite3 tables/rb.db "select value from rb_db_lov where key = 'data_timestamp'")"
[[ "$TS" -ge "$TS2" ]] || TS="$TS2"

VERSION="$(date --utc -d"@$TS" +%F.%H-%M-%S)"
echo ":: version generated: $VERSION"

PUBLIC_FILES="$(cd public && ls | grep -vFx index.html | tr '\n' ',' | sed 's/,$//')"
PUBLIC_REV="$(git log -1 --format="%H" public)"

cat <<EOF > .env.local
REACT_APP_VERSION=$VERSION
REACT_APP_PUBLIC_FILES=$PUBLIC_FILES
REACT_APP_PUBLIC_REV=$PUBLIC_REV
EOF

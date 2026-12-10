#!/usr/bin/env bash
# Checks the two storage modes against a running test environment (tests/run.sh up).
# By default a build lives in the uploads folder; with --store-db its code is in the database and only media is on disk.
# Switching the setting takes effect with the next deploy and removes the previous build.
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
BASE="${1:-http://localhost:8089}"
fail=0
wp()    { "$HERE/run.sh" wp "$@" 2>/dev/null; }
check() { if [ "$1" = "$2" ]; then echo "ok   $3"; else echo "FAIL $3 (want $1, got $2)"; fail=1; fi; }
code()  { curl -s -o /dev/null -w '%{http_code}' "$1"; }
state() { wp eval '
  $s = "'"$1"'"; $b = Stasimo_Store::current( $s ); $d = Stasimo_Store::build_dir( $s, $b );
  global $wpdb;
  echo substr( $b, 0, 1 ), ",", (int) $wpdb->get_var( $wpdb->prepare( "SELECT COUNT(*) FROM {$wpdb->prefix}stasimo_files WHERE mount = %s", $s ) ),
    ",", is_file( "$d/index.html" ) ? "html" : "-", ",", is_file( "$d/img/logo.svg" ) ? "svg" : "-",
    ",", count( glob( Stasimo_Store::mount_dir( $s ) . "/*" ) ), ",", count( Stasimo_Indexer::get( $s )["pages"] );
'; }

wp stasimo add store-folder --prefix=store/folder --preset=generic >/dev/null
wp stasimo add store-db     --prefix=store/db     --preset=generic --store-db >/dev/null
wp stasimo deploy store-folder /fixtures/mini-docs >/dev/null
wp stasimo deploy store-db     /fixtures/mini-docs >/dev/null

echo "--- folder (default)"
# build type, rows in db, index.html on disk, svg on disk, builds on disk, indexed pages
check "f,0,html,svg,1,3" "$(state store-folder)" "all files in the uploads folder, nothing in the database"
check 200 "$(code "$BASE/store/folder/")"                                  "page served"
check 200 "$(code "$BASE/store/folder/assets/css/styles.1234abcd.css")"   "asset served"
check 404 "$(code "$BASE/store/folder/nope/")"                             "unknown page is 404"

echo "--- database"
check "b,7,-,-,1,3" "$(state store-db)"                                     "code in the database, only media on disk"
check 200 "$(code "$BASE/store/db/")"                                      "page served"
check 200 "$(code "$BASE/store/db/assets/js/main.1234abcd.js")"           "asset served"

echo "--- switching takes effect with the next deploy"
wp eval '$a = Stasimo_Mounts::all(); $a["store-folder"]["store_db"] = true; $a["store-db"]["store_db"] = false; Stasimo_Mounts::save_all( $a );' >/dev/null
check "f,0,html,svg,1,3" "$(state store-folder)" "live build untouched after changing the setting"
check 200 "$(code "$BASE/store/folder/")"      "still served"
wp stasimo deploy store-folder /fixtures/mini-docs >/dev/null
wp stasimo deploy store-db     /fixtures/mini-docs >/dev/null
check "b,7,-,-,1,3" "$(state store-folder)"    "folder -> database: old folder build removed"
check "f,0,html,svg,1,3" "$(state store-db)"     "database -> folder: old database rows removed"
check 200 "$(code "$BASE/store/folder/guide/")" "page served after switch to database"
check 200 "$(code "$BASE/store/db/guide/")"     "page served after switch to folder"
exit $fail

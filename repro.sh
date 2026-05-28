#!/usr/bin/env bash
set -euo pipefail

write_typealias_version() {
  cat <<'EOF' > app/src/foo/Foo.kt
package foo

typealias Foo = HashMap<String, String>
EOF

  cat <<'EOF' > app/src/foo/Oof.kt
package foo

fun oof(): String = bar(hashMapOf("oof" to "bar"))
EOF
}

write_value_class_version() {
  cat <<'EOF' > app/src/foo/Foo.kt
package foo

@JvmInline
value class Foo(val value: HashMap<String, String>)
EOF

  cat <<'EOF' > app/src/foo/Oof.kt
package foo

fun oof(): String = bar(Foo(hashMapOf("oof" to "bar")))
EOF
}

cleanup() {
  write_typealias_version
}

trap cleanup EXIT

write_typealias_version
./mill clean app._
./mill app.compile

write_value_class_version
if ./mill app.compile; then
  echo "expected incremental compile to fail" >&2
  exit 1
fi

./mill clean app._
./mill app.compile

echo "reproduced"

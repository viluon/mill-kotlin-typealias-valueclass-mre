Minimal Mill repro for Kotlin incremental compilation after changing a `typealias` to a `value class`.

Run:

```bash
chmod +x repro.sh
./repro.sh
```

Expected:

1. typealias state compiles
2. value-class state fails without cleaning
3. same value-class state compiles after `clean`

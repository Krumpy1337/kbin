# kbin

Userland shell, editor, and utilities for `kcore`, written in [K](https://github.com/Krumpy1337/k).

## Contents

- `ksh/` ??? interactive shell (`help`, `uname`, `whoami`, `hostname`, `pwd`, `ls`, `cat`, `write`, `ked`, `rm`, `k`, `echo`, `clear`, `uptime`, `cpuinfo`, `reboot`, `poweroff`).
- `ked/` ??? `ked` modal text editor (`NORMAL`, `INSERT`, and `COMMAND` modes: `i`, `a`, `h`/`j`/`k`/`l`, `x`, `ESC`, `:w`, `:q`, `:wq`).
- `k/` ??? embedded `/bin/k` lexer and runner (`k lex <file.k>`, `k run <file.k>`).
- `coreutils/` ??? standalone utilities (`ls.k`, `cat.k`, `kinit.k`, `kpkg.k`, `sh.k`, `libk.k`).

## Ecosystem

- **Compiler:** [Krumpy1337/k](https://github.com/Krumpy1337/k)
- **Kernel:** `kcore`
- **Userland:** [Krumpy1337/kbin](https://github.com/Krumpy1337/kbin)

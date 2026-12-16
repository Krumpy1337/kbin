# kbin

Core userland binaries, shell, editor, and utilities for [KrumpyOS](https://github.com/Krumpy1337/KrumpyOS), written in pure [K](https://github.com/Krumpy1337/k) under NASA's Power of 10 safety-critical coding rules.

## Contents

- `ksh/` — **K Shell** (`ksh.k`, `ksh_cmds.k`, `ksh_util.k`): Unix-style interactive shell (`help`, `uname`, `whoami`, `hostname`, `pwd`, `ls`, `cat`, `write`, `vi`, `rm`, `k`, `echo`, `clear`, `uptime`, `cpuinfo`, `reboot`, `poweroff`).
- `kvi/` — **kvi** (`kvi.k`): Vim-style modal text editor (`NORMAL`, `INSERT`, and `COMMAND` modes: `i`, `a`, `h`/`j`/`k`/`l`, `x`, `ESC`, `:w`, `:q`, `:wq`).
- `k/` — **Embedded `/bin/k`** (`k_tok.k`, `k_eval.k`): in-OS K lexer & execution engine (`k lex <file.k>`, `k run <file.k>`).
- `coreutils/` — standalone userland tools (`ls.k`, `cat.k`, `kinit.k`, `kpkg.k`, `sh.k`, `libk.k`).

## Ecosystem

- **Compiler:** [Krumpy1337/k](https://github.com/Krumpy1337/k)
- **Kernel:** [Krumpy1337/KrumpyOS](https://github.com/Krumpy1337/KrumpyOS)
- **Userland:** [Krumpy1337/kbin](https://github.com/Krumpy1337/kbin)

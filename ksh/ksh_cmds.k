const QEMU_EXIT_PORT = 0xF4;

void cmd_help() {
    con_puts("ksh (K Shell) built-in commands:\n");
    con_puts("  help          Show this help message\n");
    con_puts("  uname         Print kernel and architecture info\n");
    con_puts("  whoami        Print current user\n");
    con_puts("  hostname      Print system hostname\n");
    con_puts("  pwd           Print working directory\n");
    con_puts("  ls            List root filesystem entries\n");
    con_puts("  cat <file>    Display file contents\n");
    con_puts("  write <file>  Write a file (end with '.' on its own line)\n");
    con_puts("  vi <file>     Edit a file in kvi (Vim-style modal editor)\n");
    con_puts("  rm <file>     Remove a file from RAMFS\n");
    con_puts("  k run <file>  Run a K program inside KrumpyOS\n");
    con_puts("  k lex <file>  Dump tokens of a K program\n");
    con_puts("  echo <text>   Print text to console\n");
    con_puts("  clear         Clear screen\n");
    con_puts("  uptime        Print CPU cycle counter (rdtsc)\n");
    con_puts("  cpuinfo       Print CPUID, CR0, and RSP\n");
    con_puts("  reboot        Reset machine via 8042 controller\n");
    con_puts("  poweroff      Halt kernel cleanly\n");
}

void cmd_uname() {
    con_puts("KrumpyOS 0.1.0 x86_64 ksh (pure-K NASA Power-of-10 kernel)\n");
}

void cmd_cpuinfo() {
    con_puts("cpuid max leaf : ");
    con_put_u64((u64)cpuid_eax((u32)0));
    con_puts("\ncr0            : ");
    con_put_hex(read_cr0());
    con_puts("\nrsp            : ");
    con_put_hex(read_rsp());
    con_putc((u8)10);
}

void cmd_uptime() {
    con_puts("tsc cycles: ");
    con_put_u64(rdtsc());
    con_putc((u8)10);
}

void cmd_clear() {
    vga_clear();
    serial_putc((u8)27);
    serial_putc((u8)91);
    serial_putc((u8)50);
    serial_putc((u8)74);
}

void cmd_reboot() {
    con_puts("Rebooting KrumpyOS...\n");
    outb((u16)0x64, (u8)0xFE);
    hlt();
}

void cmd_write_file(u8* name, int nlen) {
    let id = ramfs_alloc_slot(name, nlen);
    if (id < 0) {
        con_puts("write: filesystem full\n");
        return;
    }
    con_puts("writing ");
    con_put_buf(name, nlen);
    con_puts(" (enter '.' on a blank line to save)\n");
    let dst = (u8*)((int)ramfs_data + id * 2048);
    let total = 0;
    let steps = 0;
    while (steps < limit_line_bytes()) {
        steps = steps + 1;
        if (total >= 1900) {
            ramfs_dlen[id] = total;
            return;
        }
        con_puts("> ");
        let llen = ksh_read_line(ksh_edit_line);
        if (llen == 1 && ksh_edit_line[0] == (u8)46) {
            ramfs_dlen[id] = total;
            con_puts("saved ");
            con_put_buf(name, nlen);
            con_puts(" (");
            con_put_u64((u64)total);
            con_puts(" B)\n");
            return;
        }
        buf_copy((u8*)((int)dst + total), ksh_edit_line, llen);
        dst[total + llen] = (u8)10;
        total = total + llen + 1;
    }
    k_warn_limit("cmd_write_file");
    ramfs_dlen[id] = total;
}

void cmd_k_tool(u8* args, int len) {
    if (buf_starts_with(args, len, "run ")) {
        let fn = (u8*)((int)args + 4);
        let flen = len - 4;
        let id = ramfs_find(fn, flen);
        if (id < 0) {
            con_puts("k: file not found: ");
            con_put_buf(fn, flen);
            con_putc((u8)10);
            return;
        }
        k_cmd_run((u8*)((int)ramfs_data + id * 2048), ramfs_dlen[id]);
        return;
    }
    if (buf_starts_with(args, len, "lex ")) {
        let fn = (u8*)((int)args + 4);
        let flen = len - 4;
        let id = ramfs_find(fn, flen);
        if (id < 0) {
            con_puts("k: file not found: ");
            con_put_buf(fn, flen);
            con_putc((u8)10);
            return;
        }
        k_cmd_lex((u8*)((int)ramfs_data + id * 2048), ramfs_dlen[id]);
        return;
    }
    con_puts("usage: k run <file.k> | k lex <file.k>\n");
}

void cmd_poweroff() {
    con_puts("KrumpyOS halted.\n");
    outb((u16)QEMU_EXIT_PORT, (u8)0x10);
    cli();
    hlt();
}

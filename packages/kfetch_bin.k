extern int k_rt_read_file(u8* path, int plen, u8* dst, int cap);
extern int k_rt_write(int fd, u8* buf, int len);

static u8 kf_buf[128];

void show_field(char* label, int llen, char* path, int plen) {
    let w0 = k_rt_write(1, (u8*)label, llen);
    assert(w0 >= 0);
    let n = k_rt_read_file((u8*)path, plen, kf_buf, 127);
    if (n > 0) {
        let w = k_rt_write(1, kf_buf, n);
        assert(w >= 0);
        return;
    }
    print("unknown\n");
}

int main() {
    print("  _  __\n");
    print(" | |/ /  kcore Ring-3 userland\n");
    print(" | ' /   ---------------------\n");
    show_field(" | . \\   OS:   ", 15, "/etc/version", 12);
    show_field(" |_|\\_\\  Host: ", 15, "/etc/hostname", 13);
    show_field("         User: ", 15, "/etc/user", 9);
    print("         ABI:  ELF64 x86_64 (Ring-3 SYSCALL)\n");
    return 0;
}

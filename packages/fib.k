extern int k_rt_write(int fd, u8* buf, int len);

static u8 fib_buf[24];

void put_u64(u64 v) {
    if (v == (u64)0) {
        fib_buf[0] = (u8)48;
        let w = k_rt_write(1, fib_buf, 1);
        assert(w >= 0);
        return;
    }
    let n = 0;
    let x = v;
    let steps = 0;
    while (steps < 21) {
        steps = steps + 1;
        if (x == (u64)0) {
            let i = n - 1;
            let s2 = 0;
            while (s2 < 21) {
                s2 = s2 + 1;
                if (i < 0) { return; }
                let w = k_rt_write(1, (u8*)((int)fib_buf + i), 1);
                assert(w >= 0);
                i = i - 1;
            }
            return;
        }
        fib_buf[n] = (u8)(48 + (int)(x % (u64)10));
        x = x / (u64)10;
        n = n + 1;
    }
}

int main() {
    let a = (u64)0;
    let b = (u64)1;
    for (let i = 0; i < 40; i += 1) {
        let t = a + b;
        a = b;
        b = t;
    }
    print("fib(40) = ");
    put_u64(a);
    print("\n");
    return 0;
}

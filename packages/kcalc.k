int eval_op(int a, int b, int op) {
    switch (op) {
        case 0: return a + b;
        case 1: return a - b;
        case 2: return a * b;
        default: return a / b;
    }
}

int main() {
    let r0 = eval_op(40, 2, 0);
    let r1 = eval_op(100, 58, 1);
    let r2 = eval_op(6, 7, 2);
    let r3 = eval_op(84, 2, 3);
    assert(r0 == 42);
    assert(r1 == 42);
    assert(r2 == 42);
    assert(r3 == 42);
    print("kcalc: 40+2=42 100-58=42 6*7=42 84/2=42 (Ring-3 OK)\n");
    return 0;
}

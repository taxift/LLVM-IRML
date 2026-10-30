// Stack-based bytecode interpreter with a switch dispatch loop.
#include <cstdio>
#include <cstdint>
#include <vector>

enum Op : uint8_t { PUSH, LOAD, STORE, ADD, SUB, MUL, LT, JMP, JZ, PRINT, HALT, DUP, POP };

struct VM {
    std::vector<int64_t> stack;
    int64_t locals[16] = {};
    long steps = 0;
};

int64_t run(const std::vector<int32_t> &code, VM &vm) {
    size_t pc = 0;
    int64_t last = 0;
    for (;;) {
        ++vm.steps;
        int32_t op = code[pc++];
        switch (op) {
        case PUSH: vm.stack.push_back(code[pc++]); break;
        case LOAD: vm.stack.push_back(vm.locals[code[pc++]]); break;
        case STORE: vm.locals[code[pc++]] = vm.stack.back(); vm.stack.pop_back(); break;
        case ADD: { int64_t b = vm.stack.back(); vm.stack.pop_back(); vm.stack.back() += b; break; }
        case SUB: { int64_t b = vm.stack.back(); vm.stack.pop_back(); vm.stack.back() -= b; break; }
        case MUL: { int64_t b = vm.stack.back(); vm.stack.pop_back(); vm.stack.back() *= b; break; }
        case LT: { int64_t b = vm.stack.back(); vm.stack.pop_back(); vm.stack.back() = vm.stack.back() < b; break; }
        case JMP: pc = (size_t)code[pc]; break;
        case JZ: {
            int64_t c = vm.stack.back(); vm.stack.pop_back();
            if (c == 0) pc = (size_t)code[pc]; else ++pc;
            break;
        }
        case PRINT: last = vm.stack.back(); vm.stack.pop_back(); std::printf("out: %lld\n", (long long)last); break;
        case DUP: vm.stack.push_back(vm.stack.back()); break;
        case POP: vm.stack.pop_back(); break;
        case HALT: return last;
        default: return -1;
        }
    }
}

// Program: sum = 0; i = 0; while (i < n) { sum += i * i; i += 1; } print sum
std::vector<int32_t> build_sum_squares(int32_t n) {
    return {
        PUSH, 0, STORE, 0,          // 0: sum = 0
        PUSH, 0, STORE, 1,          // 4: i = 0
        LOAD, 1, PUSH, n, LT,       // 8: i < n
        JZ, 33,                     // 13
        LOAD, 0, LOAD, 1, DUP, MUL, ADD, STORE, 0,   // 15: sum += i*i
        LOAD, 1, PUSH, 1, ADD, STORE, 1,             // 24: i += 1
        JMP, 8,                     // 31
        LOAD, 0, PRINT, HALT        // 33
    };
}

// Program: factorial of n iteratively
std::vector<int32_t> build_factorial(int32_t n) {
    return {
        PUSH, 1, STORE, 0,          // 0: acc = 1
        PUSH, n, STORE, 1,          // 4: k = n
        PUSH, 0, LOAD, 1, LT,       // 8: 0 < k
        JZ, 31,                     // 13
        LOAD, 0, LOAD, 1, MUL, STORE, 0,             // 15: acc *= k
        LOAD, 1, PUSH, 1, SUB, STORE, 1,             // 22: k -= 1
        JMP, 8,                     // 29
        LOAD, 0, PRINT, HALT        // 31
    };
}

int main() {
    VM vm1;
    int64_t a = run(build_sum_squares(100), vm1);
    VM vm2;
    int64_t b = run(build_factorial(15), vm2);
    std::printf("sum=%lld steps=%ld fact=%lld steps=%ld\n", (long long)a, vm1.steps, (long long)b, vm2.steps);
    return 0;
}

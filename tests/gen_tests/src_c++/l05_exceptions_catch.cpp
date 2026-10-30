// Exceptions: multiple catch clauses, rethrow, nested try, noexcept, function-try-block.
#include <stdexcept>
#include <exception>

struct MyError { int code; };

int might_throw(int x) {
  if (x < 0) throw std::invalid_argument("negative");
  if (x == 0) throw MyError{42};
  if (x > 1000) throw std::overflow_error("big");
  if (x == 7) throw 7;
  return x * 2;
}

int classify(int x) {
  try {
    return might_throw(x);
  } catch (const std::invalid_argument &e) {
    return -1;
  } catch (const std::runtime_error &e) {
    return -2;
  } catch (MyError e) {
    return -e.code;
  } catch (...) {
    return -1000;
  }
}

int nested(int x) {
  try {
    try {
      return might_throw(x);
    } catch (const MyError &) {
      throw;  // rethrow
    }
  } catch (const MyError &e) {
    return e.code + 1;
  } catch (const std::exception &) {
    return 0;
  }
}

int safe_add(int a, int b) noexcept { return a + b; }

void call_noexcept(int x) noexcept { (void)might_throw(x); }  // terminates on throw

struct Holder {
  int v;
  Holder(int x) try : v(might_throw(x)) {
  } catch (...) {
    v = -1;  // implicitly rethrown at end of handler
  }
};

Holder *make_holder(int x) { return new Holder(x); }

std::exception_ptr capture(int x) {
  try { might_throw(x); } catch (...) { return std::current_exception(); }
  return nullptr;
}

void rethrow_ptr(std::exception_ptr p) { std::rethrow_exception(p); }

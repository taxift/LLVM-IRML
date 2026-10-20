struct E { int c; };
struct R { ~R(); };
void mayth(int);
int f(int x) { R r; try { mayth(x); } catch (E &e) { return e.c; } catch (int i) { try { mayth(i); } catch (...) { return 3; } return i; } return 0; }
void g() { throw E{5}; }

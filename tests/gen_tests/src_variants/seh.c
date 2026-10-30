int filt(void);
int seh(int *p) { int r = 0; __try { r = *p; } __except (filt()) { r = -1; } __try { r += 2; } __finally { r++; } return r; }

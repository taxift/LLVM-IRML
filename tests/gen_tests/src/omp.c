int par(int *a, int n) { int s = 0;
#pragma omp parallel for reduction(+:s)
  for (int i = 0; i < n; i++) s += a[i];
#pragma omp parallel
  {
#pragma omp single
    a[0] = s;
#pragma omp critical
    a[1]++;
  }
  return s; }

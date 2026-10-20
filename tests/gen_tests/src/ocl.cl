__constant int ctab[4] = {1,2,3,4};
__kernel void k(__global float *a, __global const float *b, __local float *tmp, int n) {
  int i = get_global_id(0); int l = get_local_id(0);
  tmp[l] = b[i] * ctab[i & 3]; barrier(CLK_LOCAL_MEM_FENCE);
  if (i < n) a[i] = tmp[l] + tmp[(l+1) % get_local_size(0)];
  float4 v = vload4(0, b); vstore4(v * 2.0f, 0, a);
  atomic_add((__global int*)a, 1);
}

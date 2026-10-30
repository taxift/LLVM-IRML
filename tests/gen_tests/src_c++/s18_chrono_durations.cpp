#include <chrono>

using namespace std::chrono;

long long chrono_to_ms(long long seconds, long long micros) {
  auto d = std::chrono::seconds(seconds) + microseconds(micros);
  return duration_cast<milliseconds>(d).count();
}

double chrono_hours_fraction(long long minutes) {
  duration<double, std::ratio<3600>> h = std::chrono::minutes(minutes);
  return h.count();
}

long long chrono_sum_durations(const long long *ns, int n) {
  nanoseconds total{0};
  for (int i = 0; i < n; ++i) total += nanoseconds(ns[i]);
  return duration_cast<microseconds>(total).count();
}

long long chrono_elapsed_work(int n) {
  auto t0 = steady_clock::now();
  volatile long sink = 0;
  for (int i = 0; i < n; ++i) sink = sink + i;
  auto t1 = steady_clock::now();
  return duration_cast<nanoseconds>(t1 - t0).count();
}

bool chrono_compare(long long a_ms, long long b_s) {
  return milliseconds(a_ms) < std::chrono::seconds(b_s);
}

long long chrono_floor_round(long long ms) {
  auto d = milliseconds(ms);
  return floor<std::chrono::seconds>(d).count() * 10 + round<std::chrono::seconds>(d).count();
}

long long chrono_time_point_shift(long long sec) {
  time_point<system_clock, std::chrono::seconds> tp{std::chrono::seconds(sec)};
  tp += hours(1);
  return tp.time_since_epoch().count();
}

#include <sstream>
#include <iostream>
#include <iomanip>
#include <string>
#include <vector>

std::string fmt_table(const std::vector<double> &vals) {
  std::ostringstream os;
  for (std::size_t i = 0; i < vals.size(); ++i)
    os << std::setw(4) << i << " | " << std::fixed << std::setprecision(3) << vals[i] << '\n';
  return os.str();
}

std::string fmt_hex(unsigned v) {
  std::ostringstream os;
  os << "0x" << std::hex << std::uppercase << std::setfill('0') << std::setw(8) << v;
  return os.str();
}

int fmt_parse_ints(const std::string &line) {
  std::istringstream is(line);
  int x, s = 0;
  while (is >> x) s += x;
  return s;
}

std::vector<std::string> fmt_split(const std::string &s, char delim) {
  std::vector<std::string> out;
  std::stringstream ss(s);
  std::string tok;
  while (std::getline(ss, tok, delim)) out.push_back(tok);
  return out;
}

void fmt_print(const std::string &name, double v) {
  std::cout << std::left << std::setw(10) << name << std::right
            << std::scientific << std::setprecision(2) << v << std::endl;
}

std::string fmt_bool(bool b) {
  std::ostringstream os;
  os << std::boolalpha << b << ' ' << std::noboolalpha << b;
  return os.str();
}

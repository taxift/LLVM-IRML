// A small JSON-like value tree using std::variant and std::map, with a printer and a query.
#include <cstdio>
#include <map>
#include <memory>
#include <string>
#include <variant>
#include <vector>

struct Value;
using Array = std::vector<Value>;
using Object = std::map<std::string, Value>;

struct Value {
    std::variant<std::nullptr_t, bool, double, std::string, std::shared_ptr<Array>, std::shared_ptr<Object>> v;
    Value() : v(nullptr) {}
    Value(bool b) : v(b) {}
    Value(double d) : v(d) {}
    Value(int i) : v((double)i) {}
    Value(const char *s) : v(std::string(s)) {}
    Value(Array a) : v(std::make_shared<Array>(std::move(a))) {}
    Value(Object o) : v(std::make_shared<Object>(std::move(o))) {}
};

void escape_into(std::string &out, const std::string &s) {
    out.push_back('"');
    for (char c : s) {
        if (c == '"' || c == '\\') { out.push_back('\\'); out.push_back(c); }
        else if (c == '\n') out += "\\n";
        else out.push_back(c);
    }
    out.push_back('"');
}

struct Printer {
    std::string &out;
    int indent;
    void pad() { out.append((size_t)indent * 2, ' '); }
    void operator()(std::nullptr_t) { out += "null"; }
    void operator()(bool b) { out += b ? "true" : "false"; }
    void operator()(double d) {
        char buf[32];
        std::snprintf(buf, sizeof buf, "%g", d);
        out += buf;
    }
    void operator()(const std::string &s) { escape_into(out, s); }
    void operator()(const std::shared_ptr<Array> &a) {
        out += "[";
        for (size_t i = 0; i < a->size(); ++i) {
            if (i) out += ", ";
            std::visit(Printer{out, indent}, (*a)[i].v);
        }
        out += "]";
    }
    void operator()(const std::shared_ptr<Object> &o) {
        out += "{\n";
        size_t i = 0;
        for (const auto &kv : *o) {
            ++indent; pad();
            escape_into(out, kv.first);
            out += ": ";
            std::visit(Printer{out, indent}, kv.second.v);
            --indent;
            out += (++i < o->size()) ? ",\n" : "\n";
        }
        pad();
        out += "}";
    }
};

std::string to_json(const Value &v) {
    std::string s;
    std::visit(Printer{s, 0}, v.v);
    return s;
}

double sum_numbers(const Value &v) {
    if (auto d = std::get_if<double>(&v.v)) return *d;
    double s = 0;
    if (auto a = std::get_if<std::shared_ptr<Array>>(&v.v))
        for (const Value &e : **a) s += sum_numbers(e);
    if (auto o = std::get_if<std::shared_ptr<Object>>(&v.v))
        for (const auto &kv : **o) s += sum_numbers(kv.second);
    return s;
}

int main() {
    Value doc = Object{
        {"name", "corpus"},
        {"version", 3},
        {"enabled", true},
        {"weights", Array{1.5, 2.25, 4}},
        {"meta", Object{{"author", "tester \"x\""}, {"tags", Array{"a", "b", Value()}}, {"depth", 2}}},
    };
    std::printf("%s\n", to_json(doc).c_str());
    std::printf("sum of numbers = %g\n", sum_numbers(doc));
    return 0;
}

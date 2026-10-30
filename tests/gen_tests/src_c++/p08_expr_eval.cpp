// Tiny tokenizer plus recursive-descent evaluator for arithmetic expressions.
#include <cstdio>
#include <cctype>
#include <cmath>
#include <string>
#include <vector>
#include <map>

enum class Tok { Num, Ident, Plus, Minus, Star, Slash, Caret, LParen, RParen, End };

struct Token { Tok kind; double value; std::string text; };

std::vector<Token> tokenize(const std::string &src) {
    std::vector<Token> out;
    size_t i = 0;
    while (i < src.size()) {
        char c = src[i];
        if (std::isspace((unsigned char)c)) { ++i; continue; }
        if (std::isdigit((unsigned char)c) || c == '.') {
            size_t j = i;
            while (j < src.size() && (std::isdigit((unsigned char)src[j]) || src[j] == '.')) ++j;
            out.push_back({Tok::Num, std::stod(src.substr(i, j - i)), ""});
            i = j;
        } else if (std::isalpha((unsigned char)c)) {
            size_t j = i;
            while (j < src.size() && std::isalnum((unsigned char)src[j])) ++j;
            out.push_back({Tok::Ident, 0, src.substr(i, j - i)});
            i = j;
        } else {
            Tok k = c == '+' ? Tok::Plus : c == '-' ? Tok::Minus : c == '*' ? Tok::Star
                  : c == '/' ? Tok::Slash : c == '^' ? Tok::Caret : c == '(' ? Tok::LParen : Tok::RParen;
            out.push_back({k, 0, ""});
            ++i;
        }
    }
    out.push_back({Tok::End, 0, ""});
    return out;
}

class Parser {
public:
    Parser(std::vector<Token> toks, const std::map<std::string, double> &vars)
        : toks_(std::move(toks)), vars_(vars) {}
    double parse() { return expr(); }
private:
    const Token &peek() const { return toks_[pos_]; }
    bool accept(Tok k) { if (peek().kind == k) { ++pos_; return true; } return false; }
    double expr() {
        double v = term();
        for (;;) {
            if (accept(Tok::Plus)) v += term();
            else if (accept(Tok::Minus)) v -= term();
            else return v;
        }
    }
    double term() {
        double v = power();
        for (;;) {
            if (accept(Tok::Star)) v *= power();
            else if (accept(Tok::Slash)) v /= power();
            else return v;
        }
    }
    double power() {
        double base = unary();
        if (accept(Tok::Caret)) return std::pow(base, power());
        return base;
    }
    double unary() {
        if (accept(Tok::Minus)) return -unary();
        return primary();
    }
    double primary() {
        Token t = peek();
        ++pos_;
        if (t.kind == Tok::Num) return t.value;
        if (t.kind == Tok::Ident) {
            if (t.text == "sqrt" && accept(Tok::LParen)) { double v = expr(); accept(Tok::RParen); return std::sqrt(v); }
            auto it = vars_.find(t.text);
            return it == vars_.end() ? 0.0 : it->second;
        }
        if (t.kind == Tok::LParen) { double v = expr(); accept(Tok::RParen); return v; }
        return 0.0;
    }
    std::vector<Token> toks_;
    const std::map<std::string, double> &vars_;
    size_t pos_ = 0;
};

double evaluate(const std::string &src, const std::map<std::string, double> &vars) {
    Parser p(tokenize(src), vars);
    return p.parse();
}

int main() {
    std::map<std::string, double> vars{{"x", 3.0}, {"y", 4.0}, {"pi", 3.14159265358979}};
    const char *exprs[] = {"1 + 2 * 3", "(1 + 2) * 3", "2 ^ 3 ^ 2", "sqrt(x*x + y*y)",
                           "-x + y / 2", "pi * 2.5 ^ 2"};
    for (const char *e : exprs) std::printf("%-18s = %g\n", e, evaluate(e, vars));
    return 0;
}

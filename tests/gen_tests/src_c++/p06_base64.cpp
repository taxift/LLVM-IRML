// Base64 encode/decode with round-trip checks.
#include <cstdio>
#include <cstdint>
#include <string>
#include <vector>

static const char kAlphabet[] =
    "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";

std::string base64_encode(const uint8_t *data, size_t n) {
    std::string out;
    out.reserve((n + 2) / 3 * 4);
    size_t i = 0;
    for (; i + 2 < n; i += 3) {
        uint32_t v = (uint32_t)data[i] << 16 | (uint32_t)data[i + 1] << 8 | data[i + 2];
        out.push_back(kAlphabet[(v >> 18) & 63]);
        out.push_back(kAlphabet[(v >> 12) & 63]);
        out.push_back(kAlphabet[(v >> 6) & 63]);
        out.push_back(kAlphabet[v & 63]);
    }
    if (i < n) {
        uint32_t v = (uint32_t)data[i] << 16;
        if (i + 1 < n) v |= (uint32_t)data[i + 1] << 8;
        out.push_back(kAlphabet[(v >> 18) & 63]);
        out.push_back(kAlphabet[(v >> 12) & 63]);
        out.push_back(i + 1 < n ? kAlphabet[(v >> 6) & 63] : '=');
        out.push_back('=');
    }
    return out;
}

int decode_char(char c) {
    if (c >= 'A' && c <= 'Z') return c - 'A';
    if (c >= 'a' && c <= 'z') return c - 'a' + 26;
    if (c >= '0' && c <= '9') return c - '0' + 52;
    if (c == '+') return 62;
    if (c == '/') return 63;
    return -1;
}

bool base64_decode(const std::string &in, std::vector<uint8_t> &out) {
    out.clear();
    uint32_t acc = 0;
    int bits = 0;
    for (char c : in) {
        if (c == '=') break;
        int d = decode_char(c);
        if (d < 0) return false;
        acc = (acc << 6) | (uint32_t)d;
        bits += 6;
        if (bits >= 8) {
            bits -= 8;
            out.push_back((uint8_t)(acc >> bits));
        }
    }
    return true;
}

bool round_trip(const std::vector<uint8_t> &data) {
    std::string enc = base64_encode(data.data(), data.size());
    std::vector<uint8_t> dec;
    if (!base64_decode(enc, dec)) return false;
    return dec == data;
}

int main() {
    const char *s = "Many hands make light work.";
    std::string e = base64_encode(reinterpret_cast<const uint8_t *>(s), 27);
    std::printf("%s\n", e.c_str());
    int ok = 0;
    for (size_t len = 0; len < 64; ++len) {
        std::vector<uint8_t> d(len);
        for (size_t i = 0; i < len; ++i) d[i] = (uint8_t)(i * 97 + len);
        ok += round_trip(d);
    }
    std::printf("round trips ok: %d/64\n", ok);
    return 0;
}

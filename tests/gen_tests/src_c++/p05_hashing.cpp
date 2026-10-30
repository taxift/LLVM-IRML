// CRC32 (table-driven and bitwise), FNV-1a 32/64, and Adler-32 checksums.
#include <cstdio>
#include <cstdint>
#include <cstring>
#include <vector>
#include <string>

static uint32_t crc_table[256];

void crc32_init() {
    for (uint32_t i = 0; i < 256; ++i) {
        uint32_t c = i;
        for (int k = 0; k < 8; ++k) c = (c & 1) ? 0xEDB88320u ^ (c >> 1) : c >> 1;
        crc_table[i] = c;
    }
}

uint32_t crc32_table(const uint8_t *data, size_t n) {
    uint32_t c = 0xFFFFFFFFu;
    for (size_t i = 0; i < n; ++i) c = crc_table[(c ^ data[i]) & 0xFF] ^ (c >> 8);
    return c ^ 0xFFFFFFFFu;
}

uint32_t crc32_bitwise(const uint8_t *data, size_t n) {
    uint32_t c = 0xFFFFFFFFu;
    for (size_t i = 0; i < n; ++i) {
        c ^= data[i];
        for (int k = 0; k < 8; ++k) c = (c >> 1) ^ (0xEDB88320u & (0u - (c & 1u)));
    }
    return ~c;
}

uint32_t fnv1a32(const uint8_t *data, size_t n) {
    uint32_t h = 2166136261u;
    for (size_t i = 0; i < n; ++i) { h ^= data[i]; h *= 16777619u; }
    return h;
}

uint64_t fnv1a64(const std::string &s) {
    uint64_t h = 14695981039346656037ull;
    for (unsigned char ch : s) { h ^= ch; h *= 1099511628211ull; }
    return h;
}

uint32_t adler32(const uint8_t *data, size_t n) {
    uint32_t a = 1, b = 0;
    for (size_t i = 0; i < n; ++i) {
        a = (a + data[i]) % 65521u;
        b = (b + a) % 65521u;
    }
    return (b << 16) | a;
}

void fill_buffer(uint8_t *buf, size_t n) {
    for (size_t i = 0; i < n; ++i) buf[i] = (uint8_t)(i * 31u + (i >> 3));
}

int main() {
    crc32_init();
    const char *msg = "The quick brown fox jumps over the lazy dog";
    size_t len = std::strlen(msg);
    const uint8_t *p = reinterpret_cast<const uint8_t *>(msg);
    std::printf("crc32=%08x bitwise=%08x\n", crc32_table(p, len), crc32_bitwise(p, len));
    std::printf("fnv1a32=%08x fnv1a64=%016llx adler=%08x\n", fnv1a32(p, len),
                (unsigned long long)fnv1a64(msg), adler32(p, len));
    std::vector<uint8_t> big(1 << 16);
    fill_buffer(big.data(), big.size());
    std::printf("big crc=%08x fnv=%08x\n", crc32_table(big.data(), big.size()),
                fnv1a32(big.data(), big.size()));
    return 0;
}

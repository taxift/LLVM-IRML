// Image processing on uint8 grayscale buffers: box blur, 3x3 convolution, threshold, histogram.
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <vector>

struct Image {
    int w, h;
    std::vector<uint8_t> px;
    Image(int w_, int h_) : w(w_), h(h_), px((size_t)w_ * h_, 0) {}
    uint8_t at(int x, int y) const {
        x = x < 0 ? 0 : (x >= w ? w - 1 : x);
        y = y < 0 ? 0 : (y >= h ? h - 1 : y);
        return px[(size_t)y * w + x];
    }
};

void box_blur_h(const uint8_t *src, uint8_t *dst, int w, int h, int r) {
    for (int y = 0; y < h; ++y) {
        const uint8_t *row = src + (size_t)y * w;
        uint8_t *out = dst + (size_t)y * w;
        for (int x = 0; x < w; ++x) {
            int sum = 0, cnt = 0;
            for (int k = -r; k <= r; ++k) {
                int xx = x + k;
                if (xx >= 0 && xx < w) { sum += row[xx]; ++cnt; }
            }
            out[x] = (uint8_t)(sum / cnt);
        }
    }
}

void transpose(const uint8_t *src, uint8_t *dst, int w, int h) {
    for (int y = 0; y < h; ++y)
        for (int x = 0; x < w; ++x) dst[(size_t)x * h + y] = src[(size_t)y * w + x];
}

Image box_blur(const Image &in, int r) {
    Image tmp(in.w, in.h), t2(in.h, in.w), out(in.w, in.h);
    box_blur_h(in.px.data(), tmp.px.data(), in.w, in.h, r);
    transpose(tmp.px.data(), t2.px.data(), in.w, in.h);
    box_blur_h(t2.px.data(), tmp.px.data(), in.h, in.w, r);
    transpose(tmp.px.data(), out.px.data(), in.h, in.w);
    return out;
}

Image convolve3x3(const Image &in, const int k[9], int divisor) {
    Image out(in.w, in.h);
    for (int y = 0; y < in.h; ++y)
        for (int x = 0; x < in.w; ++x) {
            int s = 0;
            for (int dy = -1; dy <= 1; ++dy)
                for (int dx = -1; dx <= 1; ++dx) s += k[(dy + 1) * 3 + dx + 1] * in.at(x + dx, y + dy);
            s = std::abs(s) / divisor;
            out.px[(size_t)y * in.w + x] = (uint8_t)(s > 255 ? 255 : s);
        }
    return out;
}

void threshold(uint8_t *p, size_t n, uint8_t t) {
    for (size_t i = 0; i < n; ++i) p[i] = p[i] >= t ? 255 : 0;
}

void histogram(const uint8_t *p, size_t n, uint32_t hist[256]) {
    for (int i = 0; i < 256; ++i) hist[i] = 0;
    for (size_t i = 0; i < n; ++i) ++hist[p[i]];
}

int main() {
    Image img(256, 192);
    for (int y = 0; y < img.h; ++y)
        for (int x = 0; x < img.w; ++x)
            img.px[(size_t)y * img.w + x] = (uint8_t)(((x / 16 + y / 16) & 1) ? 220 : 30) ^ (uint8_t)(x * y);
    Image blurred = box_blur(img, 3);
    const int sobel_x[9] = {-1, 0, 1, -2, 0, 2, -1, 0, 1};
    Image edges = convolve3x3(blurred, sobel_x, 1);
    threshold(edges.px.data(), edges.px.size(), 64);
    uint32_t hist[256];
    histogram(blurred.px.data(), blurred.px.size(), hist);
    uint32_t edge_hist[256];
    histogram(edges.px.data(), edges.px.size(), edge_hist);
    std::printf("hist[30]=%u hist[220]=%u edges=%u\n", hist[30], hist[220], edge_hist[255]);
    return 0;
}

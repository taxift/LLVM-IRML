// LRU cache built on std::list + std::unordered_map, driven by a synthetic workload.
#include <cstdio>
#include <cstdint>
#include <list>
#include <unordered_map>
#include <utility>

template <typename K, typename V>
class LRUCache {
public:
    explicit LRUCache(size_t cap) : cap_(cap) {}
    bool get(const K &key, V &out) {
        auto it = map_.find(key);
        if (it == map_.end()) { ++misses_; return false; }
        items_.splice(items_.begin(), items_, it->second);
        out = it->second->second;
        ++hits_;
        return true;
    }
    void put(const K &key, const V &val) {
        auto it = map_.find(key);
        if (it != map_.end()) {
            it->second->second = val;
            items_.splice(items_.begin(), items_, it->second);
            return;
        }
        if (items_.size() == cap_) {
            map_.erase(items_.back().first);
            items_.pop_back();
            ++evictions_;
        }
        items_.emplace_front(key, val);
        map_[key] = items_.begin();
    }
    size_t size() const { return items_.size(); }
    uint64_t hits() const { return hits_; }
    uint64_t misses() const { return misses_; }
    uint64_t evictions() const { return evictions_; }
private:
    size_t cap_;
    std::list<std::pair<K, V>> items_;
    std::unordered_map<K, typename std::list<std::pair<K, V>>::iterator> map_;
    uint64_t hits_ = 0, misses_ = 0, evictions_ = 0;
};

uint64_t expensive(uint32_t key) {
    uint64_t h = key;
    for (int i = 0; i < 16; ++i) h = h * 6364136223846793005ull + 1442695040888963407ull;
    return h;
}

uint64_t simulate(LRUCache<uint32_t, uint64_t> &cache, int requests, uint32_t seed) {
    uint64_t checksum = 0;
    for (int r = 0; r < requests; ++r) {
        seed = seed * 1664525u + 1013904223u;
        // skewed: 80% of requests go to a hot set of 64 keys
        uint32_t key = ((seed >> 24) < 205) ? (seed >> 8) % 64 : (seed >> 8) % 4096;
        uint64_t v;
        if (!cache.get(key, v)) {
            v = expensive(key);
            cache.put(key, v);
        }
        checksum ^= v + r;
    }
    return checksum;
}

int main() {
    LRUCache<uint32_t, uint64_t> cache(128);
    uint64_t c = simulate(cache, 100000, 42);
    std::printf("checksum=%016llx size=%zu hits=%llu misses=%llu evictions=%llu\n",
                (unsigned long long)c, cache.size(), (unsigned long long)cache.hits(),
                (unsigned long long)cache.misses(), (unsigned long long)cache.evictions());
    return 0;
}

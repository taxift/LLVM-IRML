// RTTI: typeid, type_info comparison, dynamic_cast (pointer, reference, cross-cast).
#include <typeinfo>

struct Animal { virtual ~Animal() = default; virtual int legs() const = 0; };
struct Pet { virtual ~Pet() = default; int owner = 0; };
struct Dog : Animal, Pet { int legs() const override { return 4; } };
struct Bird : Animal { int legs() const override { return 2; } };
struct Parrot : Bird, Pet { int words = 10; };

int count_dogs(Animal *const *a, int n) {
  int c = 0;
  for (int i = 0; i < n; ++i)
    if (dynamic_cast<Dog *>(a[i])) ++c;
  return c;
}

Pet *animal_to_pet(Animal *a) { return dynamic_cast<Pet *>(a); }

void *most_derived(Animal *a) { return dynamic_cast<void *>(a); }

int parrot_words(Animal &a) {
  try {
    return dynamic_cast<Parrot &>(a).words;
  } catch (const std::bad_cast &) {
    return -1;
  }
}

bool same_type(const Animal &a, const Animal &b) { return typeid(a) == typeid(b); }

const char *type_name(const Animal &a) { return typeid(a).name(); }

bool is_bird_exact(const Animal *a) { return typeid(*a) == typeid(Bird); }

const std::type_info &static_info() { return typeid(Parrot); }

unsigned long type_hash(const Animal &a) { return typeid(a).hash_code(); }

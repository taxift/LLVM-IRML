// Virtual inheritance: diamond hierarchy with VTT and virtual base offsets.
struct Base {
  int id;
  explicit Base(int i) : id(i) {}
  virtual ~Base() = default;
  virtual int value() const { return id; }
};

struct Left : virtual Base {
  int l;
  Left(int i) : Base(i), l(i * 2) {}
  int value() const override { return Base::value() + l; }
  virtual int left_only() const { return l; }
};

struct Right : virtual Base {
  int r;
  Right(int i) : Base(i), r(i * 3) {}
  virtual int right_only() const { return r; }
};

struct Diamond : Left, Right {
  int d;
  Diamond(int i) : Base(i + 100), Left(i), Right(i), d(i) {}
  int value() const override { return Left::value() + r + d; }
};

int base_id_via_right(const Right &r) { return r.id; }
int base_id_via_left(const Left *l) { return l->id; }
Base *right_to_base(Right *r) { return r; }

int diamond_value(const Diamond &d) {
  const Base &b = d;
  return b.value() + d.left_only() + d.right_only();
}

Diamond *make_diamond(int i) { return new Diamond(i); }
void kill_base(Base *b) { delete b; }

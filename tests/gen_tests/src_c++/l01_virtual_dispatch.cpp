// Virtual functions and pure virtual abstract classes.
struct Shape {
  virtual ~Shape() = default;
  virtual double area() const = 0;
  virtual double perimeter() const = 0;
  virtual const char *name() const { return "shape"; }
};

struct Rect : Shape {
  double w, h;
  Rect(double w, double h) : w(w), h(h) {}
  double area() const override { return w * h; }
  double perimeter() const override { return 2 * (w + h); }
  const char *name() const override { return "rect"; }
};

struct Square final : Rect {
  explicit Square(double s) : Rect(s, s) {}
  const char *name() const override { return "square"; }
};

struct Circle : Shape {
  double r;
  explicit Circle(double r) : r(r) {}
  double area() const override { return 3.14159265358979 * r * r; }
  double perimeter() const override { return 2 * 3.14159265358979 * r; }
};

double total_area(Shape *const *shapes, int n) {
  double sum = 0;
  for (int i = 0; i < n; ++i)
    sum += shapes[i]->area();
  return sum;
}

double square_area_devirt(const Square &s) { return s.area(); }

Shape *make_shape(int kind, double v) {
  switch (kind) {
  case 0: return new Rect(v, v * 2);
  case 1: return new Square(v);
  default: return new Circle(v);
  }
}

void destroy_shape(Shape *s) { delete s; }

const char *shape_name(const Shape &s) { return s.name(); }

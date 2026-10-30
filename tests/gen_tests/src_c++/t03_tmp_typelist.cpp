// Compile-time metaprogramming: recursive templates, integral_constant, type lists.
#include <cstddef>
#include <cstdint>
#include <type_traits>

template <unsigned N>
struct Fib : std::integral_constant<std::uint64_t, Fib<N - 1>::value + Fib<N - 2>::value> {};
template <> struct Fib<0> : std::integral_constant<std::uint64_t, 0> {};
template <> struct Fib<1> : std::integral_constant<std::uint64_t, 1> {};

template <std::uint64_t B, unsigned E>
struct Pow : std::integral_constant<std::uint64_t, B * Pow<B, E - 1>::value> {};
template <std::uint64_t B> struct Pow<B, 0> : std::integral_constant<std::uint64_t, 1> {};

template <typename... Ts> struct TypeList {};

template <typename L> struct Length;
template <typename... Ts>
struct Length<TypeList<Ts...>> : std::integral_constant<std::size_t, sizeof...(Ts)> {};

template <typename L, typename T> struct IndexOf;
template <typename T, typename... Ts>
struct IndexOf<TypeList<T, Ts...>, T> : std::integral_constant<std::size_t, 0> {};
template <typename U, typename... Ts, typename T>
struct IndexOf<TypeList<U, Ts...>, T>
    : std::integral_constant<std::size_t, 1 + IndexOf<TypeList<Ts...>, T>::value> {};

template <typename L> struct MaxSize;
template <typename T> struct MaxSize<TypeList<T>> : std::integral_constant<std::size_t, sizeof(T)> {};
template <typename T, typename... Ts>
struct MaxSize<TypeList<T, Ts...>>
    : std::integral_constant<std::size_t, (sizeof(T) > MaxSize<TypeList<Ts...>>::value
                                               ? sizeof(T) : MaxSize<TypeList<Ts...>>::value)> {};

template <typename L, template <typename> class F> struct Map;
template <typename... Ts, template <typename> class F>
struct Map<TypeList<Ts...>, F> { using type = TypeList<typename F<Ts>::type...>; };

template <typename L, std::size_t I> struct At;
template <typename T, typename... Ts> struct At<TypeList<T, Ts...>, 0> { using type = T; };
template <typename T, typename... Ts, std::size_t I>
struct At<TypeList<T, Ts...>, I> { using type = typename At<TypeList<Ts...>, I - 1>::type; };

using Scalars = TypeList<std::int8_t, std::int16_t, std::int32_t, std::int64_t, float, double>;
using Ptrs = Map<Scalars, std::add_pointer>::type;

static_assert(Fib<50>::value == 12586269025ULL, "fib");
static_assert(Pow<3, 20>::value == 3486784401ULL, "pow");
static_assert(Length<Scalars>::value == 6, "len");
static_assert(IndexOf<Scalars, float>::value == 4, "idx");
static_assert(MaxSize<Scalars>::value == 8, "max");
static_assert(std::is_same_v<At<Ptrs, 5>::type, double *>, "at");

// Table of Fibonacci numbers materialized from a pack.
template <unsigned... Is>
constexpr std::uint64_t fib_table[] = {Fib<Is>::value...};

std::uint64_t t03_fib_lookup(unsigned i) {
  return fib_table<0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15>[i & 15];
}

std::size_t t03_scalar_size(unsigned i) {
  constexpr std::size_t sizes[] = {sizeof(At<Scalars, 0>::type), sizeof(At<Scalars, 1>::type),
                                   sizeof(At<Scalars, 2>::type), sizeof(At<Scalars, 3>::type),
                                   sizeof(At<Scalars, 4>::type), sizeof(At<Scalars, 5>::type)};
  return sizes[i % Length<Scalars>::value];
}

std::uint64_t t03_constants() { return Fib<60>::value + Pow<2, 40>::value; }

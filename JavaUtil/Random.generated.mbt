///|
/// An instance of this class is used to generate a stream of pseudorandom numbers; its period is only 248.
/// Docs: <https://developer.android.com/reference/java/util/Random>
/// java: java.util.Random
pub struct Random(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Random with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Random with fn from_jobject(obj) {
  Random(obj)
}

///|
pub impl @JniRuntime.JavaObject for Random with fn static_class_name() {
  Some(b"java/util/Random")
}

///|
pub impl Eq for Random with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Random with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Random with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Random with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Random with Eq::{equal, not_equal}

///|
pub extend Random with Hash::{hash_combine, hash}

///|
pub extend Random with Show::{output, to_string}

///|
pub impl @debug.Debug for Random with fn to_repr(self) {
  @debug.Repr::opaque_("Random", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Random with @debug.Debug::{to_repr}

///|
pub(open) trait IsRandom {
  fn as_random(Self) -> Random
}

///|
pub impl IsRandom for Random with fn as_random(self) {
  self
}

///|
pub extend Random with IsRandom::{as_random}

///|
pub impl @JavaIo.IsSerializable for Random with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Random with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for Random with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Random with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilRandom.IsRandomGenerator for Random with fn as_random_generator(
  self,
) {
  @JavaUtilRandom.RandomGenerator::from_jobject(self.0)
}

///|
pub extend Random with @JavaUtilRandom.IsRandomGenerator::{as_random_generator}

///|
let m_random__doubles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"doubles", b"()Ljava/util/stream/DoubleStream;", false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom double} values, each between zero (inclusive) and one (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/Random#doubles()>
pub fn Random::doubles(self : Random) -> @JavaUtilStream.DoubleStream? {
  let value = m_random__doubles.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.DoubleStream::from_jobject(obj))
  }
}

///|
let m_random__doubles_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"doubles", b"(DD)Ljava/util/stream/DoubleStream;", false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom double} values, each conforming to the given origin (inclusive) and bound (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/Random#doubles(double,%20double)>
pub fn Random::doubles_double_double(
  self : Random,
  random_number_origin : Double,
  random_number_bound : Double,
) -> @JavaUtilStream.DoubleStream? {
  let args = m_random__doubles_double_double.borrow_args(2)
  args.set_f64(0, random_number_origin)
  args.set_f64(1, random_number_bound)
  let value = m_random__doubles_double_double.invoke_obj(self.0, args)
  m_random__doubles_double_double.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.DoubleStream::from_jobject(obj))
  }
}

///|
let m_random__doubles_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"doubles", b"(J)Ljava/util/stream/DoubleStream;", false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `double` values, each between zero (inclusive) and one (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/Random#doubles(long)>
pub fn Random::doubles_long(
  self : Random,
  stream_size : Int64,
) -> @JavaUtilStream.DoubleStream? {
  let value = m_random__doubles_long.invoke_obj_i64(self.0, stream_size)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.DoubleStream::from_jobject(obj))
  }
}

///|
let m_random__doubles_long_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"doubles", b"(JDD)Ljava/util/stream/DoubleStream;", false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `double` values, each conforming to the given origin (inclusive) and bound (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/Random#doubles(long,%20double,%20double)>
pub fn Random::doubles_long_double_double(
  self : Random,
  stream_size : Int64,
  random_number_origin : Double,
  random_number_bound : Double,
) -> @JavaUtilStream.DoubleStream? {
  let args = m_random__doubles_long_double_double.borrow_args(3)
  args.set_i64(0, stream_size)
  args.set_f64(1, random_number_origin)
  args.set_f64(2, random_number_bound)
  let value = m_random__doubles_long_double_double.invoke_obj(self.0, args)
  m_random__doubles_long_double_double.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.DoubleStream::from_jobject(obj))
  }
}

///|
let m_random__ints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"ints", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom `int` values.
/// Docs: <https://developer.android.com/reference/java/util/Random#ints()>
pub fn Random::ints(self : Random) -> @JavaUtilStream.IntStream? {
  let value = m_random__ints.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.IntStream::from_jobject(obj))
  }
}

///|
let m_random__ints_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"ints", b"(II)Ljava/util/stream/IntStream;", false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom int} values, each conforming to the given origin (inclusive) and bound (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/Random#ints(int,%20int)>
pub fn Random::ints_int_int(
  self : Random,
  random_number_origin : Int32,
  random_number_bound : Int32,
) -> @JavaUtilStream.IntStream? {
  let value = m_random__ints_int_int.invoke_obj_i32_i32(
    self.0,
    random_number_origin,
    random_number_bound,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.IntStream::from_jobject(obj))
  }
}

///|
let m_random__ints_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"ints", b"(J)Ljava/util/stream/IntStream;", false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `int` values.
/// Docs: <https://developer.android.com/reference/java/util/Random#ints(long)>
pub fn Random::ints_long(
  self : Random,
  stream_size : Int64,
) -> @JavaUtilStream.IntStream? {
  let value = m_random__ints_long.invoke_obj_i64(self.0, stream_size)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.IntStream::from_jobject(obj))
  }
}

///|
let m_random__ints_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"ints", b"(JII)Ljava/util/stream/IntStream;", false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `int` values, each conforming to the given origin (inclusive) and bound (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/Random#ints(long,%20int,%20int)>
pub fn Random::ints_long_int_int(
  self : Random,
  stream_size : Int64,
  random_number_origin : Int32,
  random_number_bound : Int32,
) -> @JavaUtilStream.IntStream? {
  let args = m_random__ints_long_int_int.borrow_args(3)
  args.set_i64(0, stream_size)
  args.set_i32(1, random_number_origin)
  args.set_i32(2, random_number_bound)
  let value = m_random__ints_long_int_int.invoke_obj(self.0, args)
  m_random__ints_long_int_int.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.IntStream::from_jobject(obj))
  }
}

///|
let m_random__longs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"longs", b"()Ljava/util/stream/LongStream;", false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom `long` values.
/// Docs: <https://developer.android.com/reference/java/util/Random#longs()>
pub fn Random::longs(self : Random) -> @JavaUtilStream.LongStream? {
  let value = m_random__longs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.LongStream::from_jobject(obj))
  }
}

///|
let m_random__longs_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"longs", b"(J)Ljava/util/stream/LongStream;", false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `long` values.
/// Docs: <https://developer.android.com/reference/java/util/Random#longs(long)>
pub fn Random::longs_long(
  self : Random,
  stream_size : Int64,
) -> @JavaUtilStream.LongStream? {
  let value = m_random__longs_long.invoke_obj_i64(self.0, stream_size)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.LongStream::from_jobject(obj))
  }
}

///|
let m_random__longs_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"longs", b"(JJ)Ljava/util/stream/LongStream;", false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom long} values, each conforming to the given origin (inclusive) and bound (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/Random#longs(long,%20long)>
pub fn Random::longs_long_long(
  self : Random,
  random_number_origin : Int64,
  random_number_bound : Int64,
) -> @JavaUtilStream.LongStream? {
  let args = m_random__longs_long_long.borrow_args(2)
  args.set_i64(0, random_number_origin)
  args.set_i64(1, random_number_bound)
  let value = m_random__longs_long_long.invoke_obj(self.0, args)
  m_random__longs_long_long.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.LongStream::from_jobject(obj))
  }
}

///|
let m_random__longs_long_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"longs", b"(JJJ)Ljava/util/stream/LongStream;", false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `long`, each conforming to the given origin (inclusive) and bound (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/Random#longs(long,%20long,%20long)>
pub fn Random::longs_long_long_long(
  self : Random,
  stream_size : Int64,
  random_number_origin : Int64,
  random_number_bound : Int64,
) -> @JavaUtilStream.LongStream? {
  let args = m_random__longs_long_long_long.borrow_args(3)
  args.set_i64(0, stream_size)
  args.set_i64(1, random_number_origin)
  args.set_i64(2, random_number_bound)
  let value = m_random__longs_long_long_long.invoke_obj(self.0, args)
  m_random__longs_long_long_long.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.LongStream::from_jobject(obj))
  }
}

///|
let m_random__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"<init>", b"()V", false,
)

///|
/// Creates a new random number generator.
/// Docs: <https://developer.android.com/reference/java/util/Random#Random()>
pub fn Random::new() -> Random {
  let made = m_random__new.invoke_new_0()
  match made {
    Some(obj) => Random::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Random::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_random__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"<init>", b"(J)V", false,
)

///|
/// Creates a new random number generator using a single `long` seed.
/// Docs: <https://developer.android.com/reference/java/util/Random#Random(long)>
pub fn Random::new_long(seed : Int64) -> Random {
  let args = m_random__new_long.borrow_args(1)
  args.set_i64(0, seed)
  let made = m_random__new_long.invoke_new(args)
  m_random__new_long.release_args()
  match made {
    Some(obj) => Random::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Random::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_random__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"next", b"(I)I", false,
)

///|
/// Generates the next pseudorandom number.
/// Docs: <https://developer.android.com/reference/java/util/Random#next(int)>
pub fn Random::next(self : Random, bits : Int32) -> Int32 {
  let value = m_random__next.invoke_i32_i32(self.0, bits)
  value
}

///|
let m_random__next_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"nextBoolean", b"()Z", false,
)

///|
/// Returns the next pseudorandom, uniformly distributed `boolean` value from this random number generator's sequence.
/// Docs: <https://developer.android.com/reference/java/util/Random#nextBoolean()>
pub fn Random::next_boolean(self : Random) -> Bool {
  let value = m_random__next_boolean.invoke_bool_0(self.0)
  value
}

///|
let m_random__next_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"nextBytes", b"([B)V", false,
)

///|
/// Generates random bytes and places them into a user-supplied byte array.
/// Docs: <https://developer.android.com/reference/java/util/Random#nextBytes(byte[])>
pub fn Random::next_bytes(
  self : Random,
  bytes : @JniRuntime.JByteArray,
) -> Unit {
  m_random__next_bytes.invoke_void_obj(self.0, bytes.as_jobject())
}

///|
let m_random__next_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"nextDouble", b"()D", false,
)

///|
/// Returns the next pseudorandom, uniformly distributed `double` value between `0.0` and `1.0` from this random number generator's sequence.
/// Docs: <https://developer.android.com/reference/java/util/Random#nextDouble()>
pub fn Random::next_double(self : Random) -> Double {
  let value = m_random__next_double.invoke_f64_0(self.0)
  value
}

///|
let m_random__next_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"nextFloat", b"()F", false,
)

///|
/// Returns the next pseudorandom, uniformly distributed `float` value between `0.0` and `1.0` from this random number generator's sequence.
/// Docs: <https://developer.android.com/reference/java/util/Random#nextFloat()>
pub fn Random::next_float(self : Random) -> Float {
  let value = m_random__next_float.invoke_f32_0(self.0)
  value
}

///|
let m_random__next_gaussian : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"nextGaussian", b"()D", false,
)

///|
/// Returns the next pseudorandom, Gaussian ("normally") distributed `double` value with mean `0.0` and standard deviation `1.0` from this random number generator's sequence.
/// Docs: <https://developer.android.com/reference/java/util/Random#nextGaussian()>
pub fn Random::next_gaussian(self : Random) -> Double {
  let value = m_random__next_gaussian.invoke_f64_0(self.0)
  value
}

///|
let m_random__next_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"nextInt", b"()I", false,
)

///|
/// Returns the next pseudorandom, uniformly distributed `int` value from this random number generator's sequence.
/// Docs: <https://developer.android.com/reference/java/util/Random#nextInt()>
pub fn Random::next_int(self : Random) -> Int32 {
  let value = m_random__next_int.invoke_i32_0(self.0)
  value
}

///|
let m_random__next_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"nextInt", b"(I)I", false,
)

///|
/// Returns a pseudorandom, uniformly distributed `int` value between 0 (inclusive) and the specified value (exclusive), drawn from this random number generator's sequence.
/// Docs: <https://developer.android.com/reference/java/util/Random#nextInt(int)>
pub fn Random::next_int_int(self : Random, bound : Int32) -> Int32 {
  let value = m_random__next_int_int.invoke_i32_i32(self.0, bound)
  value
}

///|
let m_random__next_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"nextLong", b"()J", false,
)

///|
/// Returns the next pseudorandom, uniformly distributed `long` value from this random number generator's sequence.
/// Docs: <https://developer.android.com/reference/java/util/Random#nextLong()>
pub fn Random::next_long(self : Random) -> Int64 {
  let value = m_random__next_long.invoke_i64_0(self.0)
  value
}

///|
let m_random__set_seed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Random", b"setSeed", b"(J)V", false,
)

///|
/// Sets the seed of this random number generator using a single `long` seed.
/// Docs: <https://developer.android.com/reference/java/util/Random#setSeed(long)>
pub fn Random::set_seed(self : Random, seed : Int64) -> Unit {
  m_random__set_seed.invoke_void_i64(self.0, seed)
}

///|
pub fn[T : @JniRuntime.JavaObject] Random::cast(obj : T) -> Random? {
  @JniRuntime.cast(obj.as_jobject())
}

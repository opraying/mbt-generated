///|
/// A generator of uniform pseudorandom values (with period 264) applicable for use in (among other contexts) isolated parallel computations that may generate subtasks.
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom>
/// java: java.util.SplittableRandom
pub struct SplittableRandom(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SplittableRandom with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SplittableRandom with fn from_jobject(obj) {
  SplittableRandom(obj)
}

///|
pub impl @JniRuntime.JavaObject for SplittableRandom with fn static_class_name() {
  Some(b"java/util/SplittableRandom")
}

///|
pub impl Eq for SplittableRandom with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SplittableRandom with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SplittableRandom with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SplittableRandom with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SplittableRandom with Eq::{equal, not_equal}

///|
pub extend SplittableRandom with Hash::{hash_combine, hash}

///|
pub extend SplittableRandom with Show::{output, to_string}

///|
pub impl @debug.Debug for SplittableRandom with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SplittableRandom",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SplittableRandom with @debug.Debug::{to_repr}

///|
pub(open) trait IsSplittableRandom {
  fn as_splittable_random(Self) -> SplittableRandom
}

///|
pub impl IsSplittableRandom for SplittableRandom with fn as_splittable_random(
  self,
) {
  self
}

///|
pub extend SplittableRandom with IsSplittableRandom::{as_splittable_random}

///|
pub impl @JavaLang.IsObject for SplittableRandom with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SplittableRandom with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilRandom.IsRandomGenerator for SplittableRandom with fn as_random_generator(
  self,
) {
  @JavaUtilRandom.RandomGenerator::from_jobject(self.0)
}

///|
pub extend SplittableRandom with @JavaUtilRandom.IsRandomGenerator::{
  as_random_generator,
}

///|
pub impl @JavaUtilRandom.IsRandomGenerator_SplittableGenerator for SplittableRandom with fn as_random_generator_splittable_generator(
  self,
) {
  @JavaUtilRandom.RandomGenerator_SplittableGenerator::from_jobject(self.0)
}

///|
pub extend SplittableRandom with @JavaUtilRandom.IsRandomGenerator_SplittableGenerator::{
  as_random_generator_splittable_generator,
}

///|
pub impl @JavaUtilRandom.IsRandomGenerator_StreamableGenerator for SplittableRandom with fn as_random_generator_streamable_generator(
  self,
) {
  @JavaUtilRandom.RandomGenerator_StreamableGenerator::from_jobject(self.0)
}

///|
pub extend SplittableRandom with @JavaUtilRandom.IsRandomGenerator_StreamableGenerator::{
  as_random_generator_streamable_generator,
}

///|
let m_splittable_random__doubles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"doubles", b"()Ljava/util/stream/DoubleStream;",
  false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom double} values from this generator and/or one split from it; each value is between zero (inclusive) and one (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#doubles()>
pub fn SplittableRandom::doubles(
  self : SplittableRandom,
) -> @JavaUtilStream.DoubleStream? {
  let value = m_splittable_random__doubles.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.DoubleStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__doubles_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"doubles", b"(DD)Ljava/util/stream/DoubleStream;",
  false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom double} values from this generator and/or one split from it; each value conforms to the given origin (inclusive) and bound (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#doubles(double,%20double)>
pub fn SplittableRandom::doubles_double_double(
  self : SplittableRandom,
  random_number_origin : Double,
  random_number_bound : Double,
) -> @JavaUtilStream.DoubleStream? {
  let args = m_splittable_random__doubles_double_double.borrow_args(2)
  args.set_f64(0, random_number_origin)
  args.set_f64(1, random_number_bound)
  let value = m_splittable_random__doubles_double_double.invoke_obj(
    self.0,
    args,
  )
  m_splittable_random__doubles_double_double.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.DoubleStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__doubles_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"doubles", b"(J)Ljava/util/stream/DoubleStream;",
  false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `double` values from this generator and/or one split from it; each value is between zero (inclusive) and one
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#doubles(long)>
pub fn SplittableRandom::doubles_long(
  self : SplittableRandom,
  stream_size : Int64,
) -> @JavaUtilStream.DoubleStream? {
  let value = m_splittable_random__doubles_long.invoke_obj_i64(
    self.0,
    stream_size,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.DoubleStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__doubles_long_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"doubles", b"(JDD)Ljava/util/stream/DoubleStream;",
  false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `double` values from this generator and/or one split from it; each value conforms to the given origin (inclusive)
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#doubles(long,%20double,%20double)>
pub fn SplittableRandom::doubles_long_double_double(
  self : SplittableRandom,
  stream_size : Int64,
  random_number_origin : Double,
  random_number_bound : Double,
) -> @JavaUtilStream.DoubleStream? {
  let args = m_splittable_random__doubles_long_double_double.borrow_args(3)
  args.set_i64(0, stream_size)
  args.set_f64(1, random_number_origin)
  args.set_f64(2, random_number_bound)
  let value = m_splittable_random__doubles_long_double_double.invoke_obj(
    self.0,
    args,
  )
  m_splittable_random__doubles_long_double_double.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.DoubleStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__ints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"ints", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom `int` values from this generator and/or one split from it.
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#ints()>
pub fn SplittableRandom::ints(
  self : SplittableRandom,
) -> @JavaUtilStream.IntStream? {
  let value = m_splittable_random__ints.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.IntStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__ints_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"ints", b"(II)Ljava/util/stream/IntStream;", false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom int} values from this generator and/or one split from it; each value conforms to the given origin (inclusive) and bound (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#ints(int,%20int)>
pub fn SplittableRandom::ints_int_int(
  self : SplittableRandom,
  random_number_origin : Int32,
  random_number_bound : Int32,
) -> @JavaUtilStream.IntStream? {
  let value = m_splittable_random__ints_int_int.invoke_obj_i32_i32(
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
let m_splittable_random__ints_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"ints", b"(J)Ljava/util/stream/IntStream;", false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `int` values from this generator and/or one split from it.
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#ints(long)>
pub fn SplittableRandom::ints_long(
  self : SplittableRandom,
  stream_size : Int64,
) -> @JavaUtilStream.IntStream? {
  let value = m_splittable_random__ints_long.invoke_obj_i64(self.0, stream_size)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.IntStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__ints_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"ints", b"(JII)Ljava/util/stream/IntStream;", false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `int` values from this generator and/or one split from it; each value conforms to the given origin (inclusive)
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#ints(long,%20int,%20int)>
pub fn SplittableRandom::ints_long_int_int(
  self : SplittableRandom,
  stream_size : Int64,
  random_number_origin : Int32,
  random_number_bound : Int32,
) -> @JavaUtilStream.IntStream? {
  let args = m_splittable_random__ints_long_int_int.borrow_args(3)
  args.set_i64(0, stream_size)
  args.set_i32(1, random_number_origin)
  args.set_i32(2, random_number_bound)
  let value = m_splittable_random__ints_long_int_int.invoke_obj(self.0, args)
  m_splittable_random__ints_long_int_int.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.IntStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__longs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"longs", b"()Ljava/util/stream/LongStream;", false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom long} values from this generator and/or one split from it.
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#longs()>
pub fn SplittableRandom::longs(
  self : SplittableRandom,
) -> @JavaUtilStream.LongStream? {
  let value = m_splittable_random__longs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.LongStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__longs_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"longs", b"(J)Ljava/util/stream/LongStream;", false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `long` values from this generator and/or one split from it.
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#longs(long)>
pub fn SplittableRandom::longs_long(
  self : SplittableRandom,
  stream_size : Int64,
) -> @JavaUtilStream.LongStream? {
  let value = m_splittable_random__longs_long.invoke_obj_i64(
    self.0,
    stream_size,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.LongStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__longs_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"longs", b"(JJ)Ljava/util/stream/LongStream;",
  false,
)

///|
/// Returns an effectively unlimited stream of pseudorandom long} values from this generator and/or one split from it; each value conforms to the given origin (inclusive) and bound (exclusive).
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#longs(long,%20long)>
pub fn SplittableRandom::longs_long_long(
  self : SplittableRandom,
  random_number_origin : Int64,
  random_number_bound : Int64,
) -> @JavaUtilStream.LongStream? {
  let args = m_splittable_random__longs_long_long.borrow_args(2)
  args.set_i64(0, random_number_origin)
  args.set_i64(1, random_number_bound)
  let value = m_splittable_random__longs_long_long.invoke_obj(self.0, args)
  m_splittable_random__longs_long_long.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.LongStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__longs_long_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"longs", b"(JJJ)Ljava/util/stream/LongStream;",
  false,
)

///|
/// Returns a stream producing the given `streamSize` number of pseudorandom `long` values from this generator and/or one split from it; each value conforms to the given origin (inclusive)
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#longs(long,%20long,%20long)>
pub fn SplittableRandom::longs_long_long_long(
  self : SplittableRandom,
  stream_size : Int64,
  random_number_origin : Int64,
  random_number_bound : Int64,
) -> @JavaUtilStream.LongStream? {
  let args = m_splittable_random__longs_long_long_long.borrow_args(3)
  args.set_i64(0, stream_size)
  args.set_i64(1, random_number_origin)
  args.set_i64(2, random_number_bound)
  let value = m_splittable_random__longs_long_long_long.invoke_obj(self.0, args)
  m_splittable_random__longs_long_long_long.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.LongStream::from_jobject(obj))
  }
}

///|
let m_splittable_random__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"<init>", b"()V", false,
)

///|
/// Creates a new SplittableRandom instance that is likely to generate sequences of values that are statistically independent of those of any other instances in the current program; and may,
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#SplittableRandom()>
pub fn SplittableRandom::new() -> SplittableRandom {
  let made = m_splittable_random__new.invoke_new_0()
  match made {
    Some(obj) => SplittableRandom::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SplittableRandom::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_splittable_random__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"<init>", b"(J)V", false,
)

///|
/// Creates a new SplittableRandom instance using the specified initial seed.
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#SplittableRandom(long)>
pub fn SplittableRandom::new_long(seed : Int64) -> SplittableRandom {
  let args = m_splittable_random__new_long.borrow_args(1)
  args.set_i64(0, seed)
  let made = m_splittable_random__new_long.invoke_new(args)
  m_splittable_random__new_long.release_args()
  match made {
    Some(obj) => SplittableRandom::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SplittableRandom::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_splittable_random__next_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"nextBytes", b"([B)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#nextBytes(byte[])>
pub fn SplittableRandom::next_bytes(
  self : SplittableRandom,
  bytes : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_splittable_random__next_bytes.invoke_void_obj(self.0, bytes.as_jobject())
}

///|
pub fn SplittableRandom::next_bytes_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_splittable_random__next_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"nextInt", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#nextInt()>
pub fn SplittableRandom::next_int(self : SplittableRandom) -> Int32 {
  let value = m_splittable_random__next_int.invoke_i32_0(self.0)
  value
}

///|
let m_splittable_random__next_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"nextLong", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#nextLong()>
pub fn SplittableRandom::next_long(self : SplittableRandom) -> Int64 {
  let value = m_splittable_random__next_long.invoke_i64_0(self.0)
  value
}

///|
let m_splittable_random__split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"split", b"()Ljava/util/SplittableRandom;", false,
)

///|
/// Constructs and returns a new SplittableRandom instance that shares no mutable state with this instance.
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#split()>
pub fn SplittableRandom::split(self : SplittableRandom) -> SplittableRandom? {
  let value = m_splittable_random__split.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SplittableRandom::from_jobject(obj))
  }
}

///|
let m_splittable_random__split_splittable_generator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"split", b"(Ljava/util/random/RandomGenerator$SplittableGenerator;)Ljava/util/SplittableRandom;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#split(java.util.random.RandomGenerator.SplittableGenerator)>
pub fn[T : @JavaUtilRandom.IsRandomGenerator_SplittableGenerator] SplittableRandom::split_splittable_generator(
  self : SplittableRandom,
  source : T,
) -> SplittableRandom? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_splittable_random__split_splittable_generator.invoke_obj_obj(
    self.0,
    source.as_random_generator_splittable_generator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SplittableRandom::from_jobject(obj))
  }
}

///|
pub fn SplittableRandom::split_splittable_generator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_splittable_random__splits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"splits", b"()Ljava/util/stream/Stream;", false,
)

///|
/// signature: ()Ljava/util/stream/Stream<Ljava/util/random/RandomGenerator$SplittableGenerator;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#splits()>
pub fn SplittableRandom::splits(
  self : SplittableRandom,
) -> @JavaUtilStream.Stream[@JavaUtilRandom.RandomGenerator_SplittableGenerator]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_splittable_random__splits.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
pub fn SplittableRandom::splits_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_splittable_random__splits_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"splits", b"(J)Ljava/util/stream/Stream;", false,
)

///|
/// signature: (J)Ljava/util/stream/Stream<Ljava/util/random/RandomGenerator$SplittableGenerator;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#splits(long)>
pub fn SplittableRandom::splits_long(
  self : SplittableRandom,
  stream_size : Int64,
) -> @JavaUtilStream.Stream[@JavaUtilRandom.RandomGenerator_SplittableGenerator]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_splittable_random__splits_long.invoke_obj_i64(
    self.0,
    stream_size,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
pub fn SplittableRandom::splits_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_splittable_random__splits_long_splittable_generator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"splits", b"(JLjava/util/random/RandomGenerator$SplittableGenerator;)Ljava/util/stream/Stream;",
  false,
)

///|
/// signature: (JLjava/util/random/RandomGenerator$SplittableGenerator;)Ljava/util/stream/Stream<Ljava/util/random/RandomGenerator$SplittableGenerator;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#splits(long,%20java.util.random.RandomGenerator.SplittableGenerator)>
pub fn[T : @JavaUtilRandom.IsRandomGenerator_SplittableGenerator] SplittableRandom::splits_long_splittable_generator(
  self : SplittableRandom,
  stream_size : Int64,
  source : T,
) -> @JavaUtilStream.Stream[@JavaUtilRandom.RandomGenerator_SplittableGenerator]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_splittable_random__splits_long_splittable_generator.borrow_args(
    2,
  )
  args.set_i64(0, stream_size)
  let held1 = source.as_random_generator_splittable_generator().as_jobject()
  args.set_obj(1, held1)
  let value = m_splittable_random__splits_long_splittable_generator.invoke_obj(
    self.0,
    args,
  )
  m_splittable_random__splits_long_splittable_generator.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
pub fn SplittableRandom::splits_long_splittable_generator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_splittable_random__splits_splittable_generator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/SplittableRandom", b"splits", b"(Ljava/util/random/RandomGenerator$SplittableGenerator;)Ljava/util/stream/Stream;",
  false,
)

///|
/// signature: (Ljava/util/random/RandomGenerator$SplittableGenerator;)Ljava/util/stream/Stream<Ljava/util/random/RandomGenerator$SplittableGenerator;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/SplittableRandom#splits(java.util.random.RandomGenerator.SplittableGenerator)>
pub fn[T : @JavaUtilRandom.IsRandomGenerator_SplittableGenerator] SplittableRandom::splits_splittable_generator(
  self : SplittableRandom,
  source : T,
) -> @JavaUtilStream.Stream[@JavaUtilRandom.RandomGenerator_SplittableGenerator]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_splittable_random__splits_splittable_generator.invoke_obj_obj(
    self.0,
    source.as_random_generator_splittable_generator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
pub fn SplittableRandom::splits_splittable_generator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] SplittableRandom::cast(
  obj : T,
) -> SplittableRandom? {
  @JniRuntime.cast(obj.as_jobject())
}

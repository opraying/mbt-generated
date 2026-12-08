///|
/// A state object for collecting statistics such as count, min, max, sum, and average.
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics>
/// java: java.util.IntSummaryStatistics
pub struct IntSummaryStatistics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntSummaryStatistics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntSummaryStatistics with fn from_jobject(
  obj,
) {
  IntSummaryStatistics(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntSummaryStatistics with fn static_class_name() {
  Some(b"java/util/IntSummaryStatistics")
}

///|
pub impl Eq for IntSummaryStatistics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntSummaryStatistics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntSummaryStatistics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntSummaryStatistics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntSummaryStatistics with Eq::{equal, not_equal}

///|
pub extend IntSummaryStatistics with Hash::{hash_combine, hash}

///|
pub extend IntSummaryStatistics with Show::{output, to_string}

///|
pub impl @debug.Debug for IntSummaryStatistics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntSummaryStatistics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntSummaryStatistics with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntSummaryStatistics {
  fn as_int_summary_statistics(Self) -> IntSummaryStatistics
}

///|
pub impl IsIntSummaryStatistics for IntSummaryStatistics with fn as_int_summary_statistics(
  self,
) {
  self
}

///|
pub extend IntSummaryStatistics with IsIntSummaryStatistics::{
  as_int_summary_statistics,
}

///|
pub impl @JavaLang.IsObject for IntSummaryStatistics with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntSummaryStatistics with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilFunction.IsIntConsumer for IntSummaryStatistics with fn as_int_consumer(
  self,
) {
  @JavaUtilFunction.IntConsumer::from_jobject(self.0)
}

///|
pub extend IntSummaryStatistics with @JavaUtilFunction.IsIntConsumer::{
  as_int_consumer,
}

///|
let m_int_summary_statistics__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IntSummaryStatistics", b"accept", b"(I)V", false,
)

///|
/// Records a new value into the summary information
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics#accept(int)>
pub fn IntSummaryStatistics::accept(
  self : IntSummaryStatistics,
  value : Int32,
) -> Unit {
  m_int_summary_statistics__accept.invoke_void_i32(self.0, value)
}

///|
let m_int_summary_statistics__average : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IntSummaryStatistics", b"getAverage", b"()D", false,
)

///|
/// Returns the arithmetic mean of values recorded, or zero if no values have been recorded.
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics#getAverage()>
pub fn IntSummaryStatistics::average(self : IntSummaryStatistics) -> Double {
  let value = m_int_summary_statistics__average.invoke_f64_0(self.0)
  value
}

///|
let m_int_summary_statistics__combine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IntSummaryStatistics", b"combine", b"(Ljava/util/IntSummaryStatistics;)V",
  false,
)

///|
/// Combines the state of another `IntSummaryStatistics` into this one.
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics#combine(java.util.IntSummaryStatistics)>
pub fn[T : IsIntSummaryStatistics] IntSummaryStatistics::combine(
  self : IntSummaryStatistics,
  other : T,
) -> Unit {
  m_int_summary_statistics__combine.invoke_void_obj(
    self.0,
    other.as_int_summary_statistics().as_jobject(),
  )
}

///|
let m_int_summary_statistics__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IntSummaryStatistics", b"getCount", b"()J", false,
)

///|
/// Returns the count of values recorded.
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics#getCount()>
pub fn IntSummaryStatistics::count(self : IntSummaryStatistics) -> Int64 {
  let value = m_int_summary_statistics__count.invoke_i64_0(self.0)
  value
}

///|
let m_int_summary_statistics__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IntSummaryStatistics", b"getMax", b"()I", false,
)

///|
/// Returns the maximum value recorded, or `Integer.MIN_VALUE` if no values have been recorded.
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics#getMax()>
pub fn IntSummaryStatistics::max(self : IntSummaryStatistics) -> Int32 {
  let value = m_int_summary_statistics__max.invoke_i32_0(self.0)
  value
}

///|
let m_int_summary_statistics__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IntSummaryStatistics", b"getMin", b"()I", false,
)

///|
/// Returns the minimum value recorded, or `Integer.MAX_VALUE` if no values have been recorded.
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics#getMin()>
pub fn IntSummaryStatistics::min(self : IntSummaryStatistics) -> Int32 {
  let value = m_int_summary_statistics__min.invoke_i32_0(self.0)
  value
}

///|
let m_int_summary_statistics__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IntSummaryStatistics", b"<init>", b"()V", false,
)

///|
/// Constructs an empty instance with zero count, zero sum, `Integer.MAX_VALUE` min, `Integer.MIN_VALUE` max and zero average.
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics#IntSummaryStatistics()>
pub fn IntSummaryStatistics::new() -> IntSummaryStatistics {
  let made = m_int_summary_statistics__new.invoke_new_0()
  match made {
    Some(obj) => IntSummaryStatistics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntSummaryStatistics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_int_summary_statistics__new_long_int_int_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IntSummaryStatistics", b"<init>", b"(JIIJ)V", false,
)

///|
/// Constructs a non-empty instance with the specified `count`, `min`, `max`, and `sum`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics#IntSummaryStatistics(long,%20int,%20int,%20long)>
pub fn IntSummaryStatistics::new_long_int_int_long(
  count : Int64,
  min : Int32,
  max : Int32,
  sum : Int64,
) -> IntSummaryStatistics raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_int_summary_statistics__new_long_int_int_long.borrow_args(4)
  args.set_i64(0, count)
  args.set_i32(1, min)
  args.set_i32(2, max)
  args.set_i64(3, sum)
  let made = m_int_summary_statistics__new_long_int_int_long.invoke_new(args)
  m_int_summary_statistics__new_long_int_int_long.release_args()
  match made {
    Some(obj) => IntSummaryStatistics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntSummaryStatistics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn IntSummaryStatistics::new_long_int_int_long_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_int_summary_statistics__sum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IntSummaryStatistics", b"getSum", b"()J", false,
)

///|
/// Returns the sum of values recorded, or zero if no values have been recorded.
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics#getSum()>
pub fn IntSummaryStatistics::sum(self : IntSummaryStatistics) -> Int64 {
  let value = m_int_summary_statistics__sum.invoke_i64_0(self.0)
  value
}

///|
let m_int_summary_statistics__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IntSummaryStatistics", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a non-empty string representation of this object suitable for debugging.
/// Docs: <https://developer.android.com/reference/java/util/IntSummaryStatistics#toString()>
pub fn IntSummaryStatistics::to_string_(self : IntSummaryStatistics) -> String? {
  let value = m_int_summary_statistics__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] IntSummaryStatistics::cast(
  obj : T,
) -> IntSummaryStatistics? {
  @JniRuntime.cast(obj.as_jobject())
}

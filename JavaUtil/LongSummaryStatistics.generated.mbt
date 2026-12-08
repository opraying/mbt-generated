///|
/// A state object for collecting statistics such as count, min, max, sum, and average.
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics>
/// java: java.util.LongSummaryStatistics
pub struct LongSummaryStatistics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LongSummaryStatistics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LongSummaryStatistics with fn from_jobject(
  obj,
) {
  LongSummaryStatistics(obj)
}

///|
pub impl @JniRuntime.JavaObject for LongSummaryStatistics with fn static_class_name() {
  Some(b"java/util/LongSummaryStatistics")
}

///|
pub impl Eq for LongSummaryStatistics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LongSummaryStatistics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LongSummaryStatistics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongSummaryStatistics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongSummaryStatistics with Eq::{equal, not_equal}

///|
pub extend LongSummaryStatistics with Hash::{hash_combine, hash}

///|
pub extend LongSummaryStatistics with Show::{output, to_string}

///|
pub impl @debug.Debug for LongSummaryStatistics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LongSummaryStatistics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LongSummaryStatistics with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongSummaryStatistics {
  fn as_long_summary_statistics(Self) -> LongSummaryStatistics
}

///|
pub impl IsLongSummaryStatistics for LongSummaryStatistics with fn as_long_summary_statistics(
  self,
) {
  self
}

///|
pub extend LongSummaryStatistics with IsLongSummaryStatistics::{
  as_long_summary_statistics,
}

///|
pub impl @JavaLang.IsObject for LongSummaryStatistics with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LongSummaryStatistics with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilFunction.IsIntConsumer for LongSummaryStatistics with fn as_int_consumer(
  self,
) {
  @JavaUtilFunction.IntConsumer::from_jobject(self.0)
}

///|
pub extend LongSummaryStatistics with @JavaUtilFunction.IsIntConsumer::{
  as_int_consumer,
}

///|
pub impl @JavaUtilFunction.IsLongConsumer for LongSummaryStatistics with fn as_long_consumer(
  self,
) {
  @JavaUtilFunction.LongConsumer::from_jobject(self.0)
}

///|
pub extend LongSummaryStatistics with @JavaUtilFunction.IsLongConsumer::{
  as_long_consumer,
}

///|
let m_long_summary_statistics__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"accept", b"(I)V", false,
)

///|
/// Records a new `int` value into the summary information.
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#accept(int)>
pub fn LongSummaryStatistics::accept(
  self : LongSummaryStatistics,
  value : Int32,
) -> Unit {
  m_long_summary_statistics__accept.invoke_void_i32(self.0, value)
}

///|
let m_long_summary_statistics__accept_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"accept", b"(J)V", false,
)

///|
/// Records a new `long` value into the summary information.
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#accept(long)>
pub fn LongSummaryStatistics::accept_long(
  self : LongSummaryStatistics,
  value : Int64,
) -> Unit {
  m_long_summary_statistics__accept_long.invoke_void_i64(self.0, value)
}

///|
let m_long_summary_statistics__average : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"getAverage", b"()D", false,
)

///|
/// Returns the arithmetic mean of values recorded, or zero if no values have been recorded.
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#getAverage()>
pub fn LongSummaryStatistics::average(self : LongSummaryStatistics) -> Double {
  let value = m_long_summary_statistics__average.invoke_f64_0(self.0)
  value
}

///|
let m_long_summary_statistics__combine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"combine", b"(Ljava/util/LongSummaryStatistics;)V",
  false,
)

///|
/// Combines the state of another `LongSummaryStatistics` into this one.
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#combine(java.util.LongSummaryStatistics)>
pub fn[T : IsLongSummaryStatistics] LongSummaryStatistics::combine(
  self : LongSummaryStatistics,
  other : T,
) -> Unit {
  m_long_summary_statistics__combine.invoke_void_obj(
    self.0,
    other.as_long_summary_statistics().as_jobject(),
  )
}

///|
let m_long_summary_statistics__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"getCount", b"()J", false,
)

///|
/// Returns the count of values recorded.
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#getCount()>
pub fn LongSummaryStatistics::count(self : LongSummaryStatistics) -> Int64 {
  let value = m_long_summary_statistics__count.invoke_i64_0(self.0)
  value
}

///|
let m_long_summary_statistics__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"getMax", b"()J", false,
)

///|
/// Returns the maximum value recorded, or `Long.MIN_VALUE` if no values have been recorded
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#getMax()>
pub fn LongSummaryStatistics::max(self : LongSummaryStatistics) -> Int64 {
  let value = m_long_summary_statistics__max.invoke_i64_0(self.0)
  value
}

///|
let m_long_summary_statistics__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"getMin", b"()J", false,
)

///|
/// Returns the minimum value recorded, or `Long.MAX_VALUE` if no values have been recorded.
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#getMin()>
pub fn LongSummaryStatistics::min(self : LongSummaryStatistics) -> Int64 {
  let value = m_long_summary_statistics__min.invoke_i64_0(self.0)
  value
}

///|
let m_long_summary_statistics__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"<init>", b"()V", false,
)

///|
/// Constructs an empty instance with zero count, zero sum, `Long.MAX_VALUE` min, `Long.MIN_VALUE` max and zero average.
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#LongSummaryStatistics()>
pub fn LongSummaryStatistics::new() -> LongSummaryStatistics {
  let made = m_long_summary_statistics__new.invoke_new_0()
  match made {
    Some(obj) => LongSummaryStatistics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LongSummaryStatistics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_long_summary_statistics__new_long_long_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"<init>", b"(JJJJ)V", false,
)

///|
/// Constructs a non-empty instance with the specified `count`, `min`, `max`, and `sum`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#LongSummaryStatistics(long,%20long,%20long,%20long)>
pub fn LongSummaryStatistics::new_long_long_long_long(
  count : Int64,
  min : Int64,
  max : Int64,
  sum : Int64,
) -> LongSummaryStatistics raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_long_summary_statistics__new_long_long_long_long.borrow_args(4)
  args.set_i64(0, count)
  args.set_i64(1, min)
  args.set_i64(2, max)
  args.set_i64(3, sum)
  let made = m_long_summary_statistics__new_long_long_long_long.invoke_new(args)
  m_long_summary_statistics__new_long_long_long_long.release_args()
  match made {
    Some(obj) => LongSummaryStatistics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LongSummaryStatistics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LongSummaryStatistics::new_long_long_long_long_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_long_summary_statistics__sum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"getSum", b"()J", false,
)

///|
/// Returns the sum of values recorded, or zero if no values have been recorded.
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#getSum()>
pub fn LongSummaryStatistics::sum(self : LongSummaryStatistics) -> Int64 {
  let value = m_long_summary_statistics__sum.invoke_i64_0(self.0)
  value
}

///|
let m_long_summary_statistics__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/LongSummaryStatistics", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a non-empty string representation of this object suitable for debugging.
/// Docs: <https://developer.android.com/reference/java/util/LongSummaryStatistics#toString()>
pub fn LongSummaryStatistics::to_string_(
  self : LongSummaryStatistics,
) -> String? {
  let value = m_long_summary_statistics__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LongSummaryStatistics::cast(
  obj : T,
) -> LongSummaryStatistics? {
  @JniRuntime.cast(obj.as_jobject())
}

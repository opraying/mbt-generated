///|
/// A state object for collecting statistics such as count, min, max, sum, and average.
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics>
/// java: java.util.DoubleSummaryStatistics
pub struct DoubleSummaryStatistics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DoubleSummaryStatistics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DoubleSummaryStatistics with fn from_jobject(
  obj,
) {
  DoubleSummaryStatistics(obj)
}

///|
pub impl @JniRuntime.JavaObject for DoubleSummaryStatistics with fn static_class_name() {
  Some(b"java/util/DoubleSummaryStatistics")
}

///|
pub impl Eq for DoubleSummaryStatistics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DoubleSummaryStatistics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DoubleSummaryStatistics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DoubleSummaryStatistics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DoubleSummaryStatistics with Eq::{equal, not_equal}

///|
pub extend DoubleSummaryStatistics with Hash::{hash_combine, hash}

///|
pub extend DoubleSummaryStatistics with Show::{output, to_string}

///|
pub impl @debug.Debug for DoubleSummaryStatistics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DoubleSummaryStatistics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DoubleSummaryStatistics with @debug.Debug::{to_repr}

///|
pub(open) trait IsDoubleSummaryStatistics {
  fn as_double_summary_statistics(Self) -> DoubleSummaryStatistics
}

///|
pub impl IsDoubleSummaryStatistics for DoubleSummaryStatistics with fn as_double_summary_statistics(
  self,
) {
  self
}

///|
pub extend DoubleSummaryStatistics with IsDoubleSummaryStatistics::{
  as_double_summary_statistics,
}

///|
pub impl @JavaLang.IsObject for DoubleSummaryStatistics with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DoubleSummaryStatistics with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilFunction.IsDoubleConsumer for DoubleSummaryStatistics with fn as_double_consumer(
  self,
) {
  @JavaUtilFunction.DoubleConsumer::from_jobject(self.0)
}

///|
pub extend DoubleSummaryStatistics with @JavaUtilFunction.IsDoubleConsumer::{
  as_double_consumer,
}

///|
let m_double_summary_statistics__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DoubleSummaryStatistics", b"accept", b"(D)V", false,
)

///|
/// Records another value into the summary information.
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics#accept(double)>
pub fn DoubleSummaryStatistics::accept(
  self : DoubleSummaryStatistics,
  value : Double,
) -> Unit {
  m_double_summary_statistics__accept.invoke_void_f64(self.0, value)
}

///|
let m_double_summary_statistics__average : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DoubleSummaryStatistics", b"getAverage", b"()D", false,
)

///|
/// Returns the arithmetic mean of values recorded, or zero if no values have been recorded.
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics#getAverage()>
pub fn DoubleSummaryStatistics::average(
  self : DoubleSummaryStatistics,
) -> Double {
  let value = m_double_summary_statistics__average.invoke_f64_0(self.0)
  value
}

///|
let m_double_summary_statistics__combine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DoubleSummaryStatistics", b"combine", b"(Ljava/util/DoubleSummaryStatistics;)V",
  false,
)

///|
/// Combines the state of another `DoubleSummaryStatistics` into this one.
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics#combine(java.util.DoubleSummaryStatistics)>
pub fn[T : IsDoubleSummaryStatistics] DoubleSummaryStatistics::combine(
  self : DoubleSummaryStatistics,
  other : T,
) -> Unit {
  m_double_summary_statistics__combine.invoke_void_obj(
    self.0,
    other.as_double_summary_statistics().as_jobject(),
  )
}

///|
let m_double_summary_statistics__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DoubleSummaryStatistics", b"getCount", b"()J", false,
)

///|
/// Return the count of values recorded.
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics#getCount()>
pub fn DoubleSummaryStatistics::count(self : DoubleSummaryStatistics) -> Int64 {
  let value = m_double_summary_statistics__count.invoke_i64_0(self.0)
  value
}

///|
let m_double_summary_statistics__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DoubleSummaryStatistics", b"getMax", b"()D", false,
)

///|
/// Returns the maximum recorded value, `Double.NaN` if any recorded value was NaN or `Double.NEGATIVE_INFINITY` if no values were recorded.
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics#getMax()>
pub fn DoubleSummaryStatistics::max(self : DoubleSummaryStatistics) -> Double {
  let value = m_double_summary_statistics__max.invoke_f64_0(self.0)
  value
}

///|
let m_double_summary_statistics__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DoubleSummaryStatistics", b"getMin", b"()D", false,
)

///|
/// Returns the minimum recorded value, `Double.NaN` if any recorded value was NaN or `Double.POSITIVE_INFINITY` if no values were recorded.
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics#getMin()>
pub fn DoubleSummaryStatistics::min(self : DoubleSummaryStatistics) -> Double {
  let value = m_double_summary_statistics__min.invoke_f64_0(self.0)
  value
}

///|
let m_double_summary_statistics__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DoubleSummaryStatistics", b"<init>", b"()V", false,
)

///|
/// Constructs an empty instance with zero count, zero sum, `Double.POSITIVE_INFINITY` min, `Double.NEGATIVE_INFINITY` max and zero average.
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics#DoubleSummaryStatistics()>
pub fn DoubleSummaryStatistics::new() -> DoubleSummaryStatistics {
  let made = m_double_summary_statistics__new.invoke_new_0()
  match made {
    Some(obj) => DoubleSummaryStatistics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DoubleSummaryStatistics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_double_summary_statistics__new_long_double_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DoubleSummaryStatistics", b"<init>", b"(JDDD)V", false,
)

///|
/// Constructs a non-empty instance with the specified `count`, `min`, `max`, and `sum`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics#DoubleSummaryStatistics(long,%20double,%20double,%20double)>
pub fn DoubleSummaryStatistics::new_long_double_double_double(
  count : Int64,
  min : Double,
  max : Double,
  sum : Double,
) -> DoubleSummaryStatistics raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_double_summary_statistics__new_long_double_double_double.borrow_args(
    4,
  )
  args.set_i64(0, count)
  args.set_f64(1, min)
  args.set_f64(2, max)
  args.set_f64(3, sum)
  let made = m_double_summary_statistics__new_long_double_double_double.invoke_new(
    args,
  )
  m_double_summary_statistics__new_long_double_double_double.release_args()
  match made {
    Some(obj) => DoubleSummaryStatistics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DoubleSummaryStatistics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DoubleSummaryStatistics::new_long_double_double_double_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_double_summary_statistics__sum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DoubleSummaryStatistics", b"getSum", b"()D", false,
)

///|
/// Returns the sum of values recorded, or zero if no values have been recorded.
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics#getSum()>
pub fn DoubleSummaryStatistics::sum(self : DoubleSummaryStatistics) -> Double {
  let value = m_double_summary_statistics__sum.invoke_f64_0(self.0)
  value
}

///|
let m_double_summary_statistics__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DoubleSummaryStatistics", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a non-empty string representation of this object suitable for debugging.
/// Docs: <https://developer.android.com/reference/java/util/DoubleSummaryStatistics#toString()>
pub fn DoubleSummaryStatistics::to_string_(
  self : DoubleSummaryStatistics,
) -> String? {
  let value = m_double_summary_statistics__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DoubleSummaryStatistics::cast(
  obj : T,
) -> DoubleSummaryStatistics? {
  @JniRuntime.cast(obj.as_jobject())
}

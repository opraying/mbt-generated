///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FractionPrecision>
/// java: android.icu.number.FractionPrecision
pub struct FractionPrecision(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FractionPrecision with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FractionPrecision with fn from_jobject(obj) {
  FractionPrecision(obj)
}

///|
pub impl @JniRuntime.JavaObject for FractionPrecision with fn static_class_name() {
  Some(b"android/icu/number/FractionPrecision")
}

///|
pub impl Eq for FractionPrecision with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FractionPrecision with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FractionPrecision with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FractionPrecision with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FractionPrecision with Eq::{equal, not_equal}

///|
pub extend FractionPrecision with Hash::{hash_combine, hash}

///|
pub extend FractionPrecision with Show::{output, to_string}

///|
pub impl @debug.Debug for FractionPrecision with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FractionPrecision",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FractionPrecision with @debug.Debug::{to_repr}

///|
pub(open) trait IsFractionPrecision {
  fn as_fraction_precision(Self) -> FractionPrecision
}

///|
pub impl IsFractionPrecision for FractionPrecision with fn as_fraction_precision(
  self,
) {
  self
}

///|
pub extend FractionPrecision with IsFractionPrecision::{as_fraction_precision}

///|
pub impl IsPrecision for FractionPrecision with fn as_precision(self) {
  Precision::from_jobject(self.0)
}

///|
pub extend FractionPrecision with IsPrecision::{as_precision}

///|
pub impl @JavaLang.IsObject for FractionPrecision with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FractionPrecision with @JavaLang.IsObject::{as_object}

///|
let m_fraction_precision__with_max_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FractionPrecision", b"withMaxDigits", b"(I)Landroid/icu/number/Precision;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FractionPrecision#withMaxDigits(int)>
pub fn FractionPrecision::with_max_digits(
  self : FractionPrecision,
  max_significant_digits : Int32,
) -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_fraction_precision__with_max_digits.invoke_obj_i32(
    self.0,
    max_significant_digits,
  )
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn FractionPrecision::with_max_digits_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_fraction_precision__with_min_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FractionPrecision", b"withMinDigits", b"(I)Landroid/icu/number/Precision;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FractionPrecision#withMinDigits(int)>
pub fn FractionPrecision::with_min_digits(
  self : FractionPrecision,
  min_significant_digits : Int32,
) -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_fraction_precision__with_min_digits.invoke_obj_i32(
    self.0,
    min_significant_digits,
  )
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn FractionPrecision::with_min_digits_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_fraction_precision__with_significant_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FractionPrecision", b"withSignificantDigits", b"(IILandroid/icu/number/NumberFormatter$RoundingPriority;)Landroid/icu/number/Precision;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FractionPrecision#withSignificantDigits(int,%20int,%20android.icu.number.NumberFormatter.RoundingPriority)>
pub fn[T : IsNumberFormatter_RoundingPriority] FractionPrecision::with_significant_digits(
  self : FractionPrecision,
  min_significant_digits : Int32,
  max_significant_digits : Int32,
  priority : T,
) -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_fraction_precision__with_significant_digits.borrow_args(3)
  args.set_i32(0, min_significant_digits)
  args.set_i32(1, max_significant_digits)
  let held2 = priority.as_number_formatter_rounding_priority().as_jobject()
  args.set_obj(2, held2)
  let value = m_fraction_precision__with_significant_digits.invoke_obj(
    self.0,
    args,
  )
  m_fraction_precision__with_significant_digits.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn FractionPrecision::with_significant_digits_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] FractionPrecision::cast(
  obj : T,
) -> FractionPrecision? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#trailingZeroDisplay(android.icu.number.NumberFormatter.TrailingZeroDisplay)>
pub fn[T : IsNumberFormatter_TrailingZeroDisplay] FractionPrecision::trailing_zero_display(
  self : FractionPrecision,
  trailing_zero_display : T,
) -> Precision? raise @JniRuntime.JniError {
  self.as_precision().trailing_zero_display(trailing_zero_display)
}

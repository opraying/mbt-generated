///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision>
/// java: android.icu.number.Precision
pub struct Precision(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Precision with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Precision with fn from_jobject(obj) {
  Precision(obj)
}

///|
pub impl @JniRuntime.JavaObject for Precision with fn static_class_name() {
  Some(b"android/icu/number/Precision")
}

///|
pub impl Eq for Precision with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Precision with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Precision with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Precision with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Precision with Eq::{equal, not_equal}

///|
pub extend Precision with Hash::{hash_combine, hash}

///|
pub extend Precision with Show::{output, to_string}

///|
pub impl @debug.Debug for Precision with fn to_repr(self) {
  @debug.Repr::opaque_("Precision", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Precision with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrecision {
  fn as_precision(Self) -> Precision
}

///|
pub impl IsPrecision for Precision with fn as_precision(self) {
  self
}

///|
pub extend Precision with IsPrecision::{as_precision}

///|
pub impl @JavaLang.IsObject for Precision with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Precision with @JavaLang.IsObject::{as_object}

///|
let m_precision__currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"currency", b"(Landroid/icu/util/Currency$CurrencyUsage;)Landroid/icu/number/CurrencyPrecision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#currency(android.icu.util.Currency.CurrencyUsage)>
pub fn[T : @AndroidIcuUtil.IsCurrency_CurrencyUsage] Precision::currency(
  currency_usage : T,
) -> CurrencyPrecision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_precision__currency.invoke_static_obj_obj(
    currency_usage.as_currency_currency_usage().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CurrencyPrecision::from_jobject(obj))
  }
}

///|
pub fn Precision::currency_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__fixed_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"fixedFraction", b"(I)Landroid/icu/number/FractionPrecision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#fixedFraction(int)>
pub fn Precision::fixed_fraction(
  min_max_fraction_places : Int32,
) -> FractionPrecision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_precision__fixed_fraction.invoke_static_obj_i32(
    min_max_fraction_places,
  )
  match value {
    None => None
    Some(obj) => Some(FractionPrecision::from_jobject(obj))
  }
}

///|
pub fn Precision::fixed_fraction_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__fixed_significant_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"fixedSignificantDigits", b"(I)Landroid/icu/number/Precision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#fixedSignificantDigits(int)>
pub fn Precision::fixed_significant_digits(
  min_max_significant_digits : Int32,
) -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_precision__fixed_significant_digits.invoke_static_obj_i32(
    min_max_significant_digits,
  )
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn Precision::fixed_significant_digits_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__increment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"increment", b"(Ljava/math/BigDecimal;)Landroid/icu/number/Precision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#increment(java.math.BigDecimal)>
pub fn[T : @JavaMath.IsBigDecimal] Precision::increment(
  rounding_increment : T,
) -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_precision__increment.invoke_static_obj_obj(
    rounding_increment.as_big_decimal().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn Precision::increment_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"integer", b"()Landroid/icu/number/FractionPrecision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#integer()>
pub fn Precision::integer() -> FractionPrecision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_precision__integer.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(FractionPrecision::from_jobject(obj))
  }
}

///|
pub fn Precision::integer_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__max_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"maxFraction", b"(I)Landroid/icu/number/FractionPrecision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#maxFraction(int)>
pub fn Precision::max_fraction(
  max_fraction_places : Int32,
) -> FractionPrecision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_precision__max_fraction.invoke_static_obj_i32(
    max_fraction_places,
  )
  match value {
    None => None
    Some(obj) => Some(FractionPrecision::from_jobject(obj))
  }
}

///|
pub fn Precision::max_fraction_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__max_significant_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"maxSignificantDigits", b"(I)Landroid/icu/number/Precision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#maxSignificantDigits(int)>
pub fn Precision::max_significant_digits(
  max_significant_digits : Int32,
) -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_precision__max_significant_digits.invoke_static_obj_i32(
    max_significant_digits,
  )
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn Precision::max_significant_digits_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__min_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"minFraction", b"(I)Landroid/icu/number/FractionPrecision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#minFraction(int)>
pub fn Precision::min_fraction(
  min_fraction_places : Int32,
) -> FractionPrecision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_precision__min_fraction.invoke_static_obj_i32(
    min_fraction_places,
  )
  match value {
    None => None
    Some(obj) => Some(FractionPrecision::from_jobject(obj))
  }
}

///|
pub fn Precision::min_fraction_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__min_max_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"minMaxFraction", b"(II)Landroid/icu/number/FractionPrecision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#minMaxFraction(int,%20int)>
pub fn Precision::min_max_fraction(
  min_fraction_places : Int32,
  max_fraction_places : Int32,
) -> FractionPrecision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_precision__min_max_fraction.borrow_args(2)
  args.set_i32(0, min_fraction_places)
  args.set_i32(1, max_fraction_places)
  let value = m_precision__min_max_fraction.invoke_static_obj(args)
  m_precision__min_max_fraction.release_args()
  match value {
    None => None
    Some(obj) => Some(FractionPrecision::from_jobject(obj))
  }
}

///|
pub fn Precision::min_max_fraction_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__min_max_significant_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"minMaxSignificantDigits", b"(II)Landroid/icu/number/Precision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#minMaxSignificantDigits(int,%20int)>
pub fn Precision::min_max_significant_digits(
  min_significant_digits : Int32,
  max_significant_digits : Int32,
) -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_precision__min_max_significant_digits.borrow_args(2)
  args.set_i32(0, min_significant_digits)
  args.set_i32(1, max_significant_digits)
  let value = m_precision__min_max_significant_digits.invoke_static_obj(args)
  m_precision__min_max_significant_digits.release_args()
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn Precision::min_max_significant_digits_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__min_significant_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"minSignificantDigits", b"(I)Landroid/icu/number/Precision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#minSignificantDigits(int)>
pub fn Precision::min_significant_digits(
  min_significant_digits : Int32,
) -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_precision__min_significant_digits.invoke_static_obj_i32(
    min_significant_digits,
  )
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn Precision::min_significant_digits_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_precision__trailing_zero_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"trailingZeroDisplay", b"(Landroid/icu/number/NumberFormatter$TrailingZeroDisplay;)Landroid/icu/number/Precision;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#trailingZeroDisplay(android.icu.number.NumberFormatter.TrailingZeroDisplay)>
pub fn[T : IsNumberFormatter_TrailingZeroDisplay] Precision::trailing_zero_display(
  self : Precision,
  trailing_zero_display : T,
) -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_precision__trailing_zero_display.invoke_obj_obj(
    self.0,
    trailing_zero_display
    .as_number_formatter_trailing_zero_display()
    .as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn Precision::trailing_zero_display_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_precision__unlimited : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Precision", b"unlimited", b"()Landroid/icu/number/Precision;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#unlimited()>
pub fn Precision::unlimited() -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_precision__unlimited.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn Precision::unlimited_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] Precision::cast(obj : T) -> Precision? {
  @JniRuntime.cast(obj.as_jobject())
}

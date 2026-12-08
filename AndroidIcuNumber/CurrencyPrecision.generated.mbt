///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/CurrencyPrecision>
/// java: android.icu.number.CurrencyPrecision
pub struct CurrencyPrecision(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CurrencyPrecision with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CurrencyPrecision with fn from_jobject(obj) {
  CurrencyPrecision(obj)
}

///|
pub impl @JniRuntime.JavaObject for CurrencyPrecision with fn static_class_name() {
  Some(b"android/icu/number/CurrencyPrecision")
}

///|
pub impl Eq for CurrencyPrecision with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CurrencyPrecision with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CurrencyPrecision with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CurrencyPrecision with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CurrencyPrecision with Eq::{equal, not_equal}

///|
pub extend CurrencyPrecision with Hash::{hash_combine, hash}

///|
pub extend CurrencyPrecision with Show::{output, to_string}

///|
pub impl @debug.Debug for CurrencyPrecision with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CurrencyPrecision",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CurrencyPrecision with @debug.Debug::{to_repr}

///|
pub(open) trait IsCurrencyPrecision {
  fn as_currency_precision(Self) -> CurrencyPrecision
}

///|
pub impl IsCurrencyPrecision for CurrencyPrecision with fn as_currency_precision(
  self,
) {
  self
}

///|
pub extend CurrencyPrecision with IsCurrencyPrecision::{as_currency_precision}

///|
pub impl IsPrecision for CurrencyPrecision with fn as_precision(self) {
  Precision::from_jobject(self.0)
}

///|
pub extend CurrencyPrecision with IsPrecision::{as_precision}

///|
pub impl @JavaLang.IsObject for CurrencyPrecision with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CurrencyPrecision with @JavaLang.IsObject::{as_object}

///|
let m_currency_precision__with_currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/CurrencyPrecision", b"withCurrency", b"(Landroid/icu/util/Currency;)Landroid/icu/number/Precision;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/CurrencyPrecision#withCurrency(android.icu.util.Currency)>
pub fn[T : @AndroidIcuUtil.IsCurrency] CurrencyPrecision::with_currency(
  self : CurrencyPrecision,
  currency : T,
) -> Precision? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_currency_precision__with_currency.invoke_obj_obj(
    self.0,
    currency.as_currency().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Precision::from_jobject(obj))
  }
}

///|
pub fn CurrencyPrecision::with_currency_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] CurrencyPrecision::cast(
  obj : T,
) -> CurrencyPrecision? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Precision#trailingZeroDisplay(android.icu.number.NumberFormatter.TrailingZeroDisplay)>
pub fn[T : IsNumberFormatter_TrailingZeroDisplay] CurrencyPrecision::trailing_zero_display(
  self : CurrencyPrecision,
  trailing_zero_display : T,
) -> Precision? raise @JniRuntime.JniError {
  self.as_precision().trailing_zero_display(trailing_zero_display)
}

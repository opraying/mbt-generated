///|
/// java: android.icu.util.CurrencyAmount
/// shell: name only
pub struct CurrencyAmount(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CurrencyAmount with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CurrencyAmount with fn from_jobject(obj) {
  CurrencyAmount(obj)
}

///|
pub impl @JniRuntime.JavaObject for CurrencyAmount with fn static_class_name() {
  Some(b"android/icu/util/CurrencyAmount")
}

///|
pub impl Eq for CurrencyAmount with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CurrencyAmount with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CurrencyAmount with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CurrencyAmount with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CurrencyAmount with Eq::{equal, not_equal}

///|
pub extend CurrencyAmount with Hash::{hash_combine, hash}

///|
pub extend CurrencyAmount with Show::{output, to_string}

///|
pub impl @debug.Debug for CurrencyAmount with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CurrencyAmount",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CurrencyAmount with @debug.Debug::{to_repr}

///|
pub(open) trait IsCurrencyAmount {
  fn as_currency_amount(Self) -> CurrencyAmount
}

///|
pub impl IsCurrencyAmount for CurrencyAmount with fn as_currency_amount(self) {
  self
}

///|
pub extend CurrencyAmount with IsCurrencyAmount::{as_currency_amount}

///|
pub impl IsMeasure for CurrencyAmount with fn as_measure(self) {
  Measure::from_jobject(self.0)
}

///|
pub extend CurrencyAmount with IsMeasure::{as_measure}

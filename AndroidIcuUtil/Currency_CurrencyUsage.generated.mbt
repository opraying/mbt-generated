///|
/// java: android.icu.util.Currency$CurrencyUsage
/// shell: name only
pub struct Currency_CurrencyUsage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Currency_CurrencyUsage with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Currency_CurrencyUsage with fn from_jobject(
  obj,
) {
  Currency_CurrencyUsage(obj)
}

///|
pub impl @JniRuntime.JavaObject for Currency_CurrencyUsage with fn static_class_name() {
  Some(b"android/icu/util/Currency$CurrencyUsage")
}

///|
pub impl Eq for Currency_CurrencyUsage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Currency_CurrencyUsage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Currency_CurrencyUsage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Currency_CurrencyUsage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Currency_CurrencyUsage with Eq::{equal, not_equal}

///|
pub extend Currency_CurrencyUsage with Hash::{hash_combine, hash}

///|
pub extend Currency_CurrencyUsage with Show::{output, to_string}

///|
pub impl @debug.Debug for Currency_CurrencyUsage with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Currency_CurrencyUsage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Currency_CurrencyUsage with @debug.Debug::{to_repr}

///|
pub(open) trait IsCurrency_CurrencyUsage {
  fn as_currency_currency_usage(Self) -> Currency_CurrencyUsage
}

///|
pub impl IsCurrency_CurrencyUsage for Currency_CurrencyUsage with fn as_currency_currency_usage(
  self,
) {
  self
}

///|
pub extend Currency_CurrencyUsage with IsCurrency_CurrencyUsage::{
  as_currency_currency_usage,
}

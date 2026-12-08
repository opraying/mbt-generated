///|
/// java: android.icu.util.Currency
/// shell: name only
pub struct Currency(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Currency with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Currency with fn from_jobject(obj) {
  Currency(obj)
}

///|
pub impl @JniRuntime.JavaObject for Currency with fn static_class_name() {
  Some(b"android/icu/util/Currency")
}

///|
pub impl Eq for Currency with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Currency with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Currency with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Currency with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Currency with Eq::{equal, not_equal}

///|
pub extend Currency with Hash::{hash_combine, hash}

///|
pub extend Currency with Show::{output, to_string}

///|
pub impl @debug.Debug for Currency with fn to_repr(self) {
  @debug.Repr::opaque_("Currency", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Currency with @debug.Debug::{to_repr}

///|
pub(open) trait IsCurrency {
  fn as_currency(Self) -> Currency
}

///|
pub impl IsCurrency for Currency with fn as_currency(self) {
  self
}

///|
pub extend Currency with IsCurrency::{as_currency}

///|
pub impl IsMeasureUnit for Currency with fn as_measure_unit(self) {
  MeasureUnit::from_jobject(self.0)
}

///|
pub extend Currency with IsMeasureUnit::{as_measure_unit}

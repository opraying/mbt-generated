///|
/// java: android.icu.math.BigDecimal
/// shell: name only
pub struct BigDecimal(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BigDecimal with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BigDecimal with fn from_jobject(obj) {
  BigDecimal(obj)
}

///|
pub impl @JniRuntime.JavaObject for BigDecimal with fn static_class_name() {
  Some(b"android/icu/math/BigDecimal")
}

///|
pub impl Eq for BigDecimal with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BigDecimal with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BigDecimal with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BigDecimal with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BigDecimal with Eq::{equal, not_equal}

///|
pub extend BigDecimal with Hash::{hash_combine, hash}

///|
pub extend BigDecimal with Show::{output, to_string}

///|
pub impl @debug.Debug for BigDecimal with fn to_repr(self) {
  @debug.Repr::opaque_("BigDecimal", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BigDecimal with @debug.Debug::{to_repr}

///|
pub(open) trait IsBigDecimal {
  fn as_big_decimal(Self) -> BigDecimal
}

///|
pub impl IsBigDecimal for BigDecimal with fn as_big_decimal(self) {
  self
}

///|
pub extend BigDecimal with IsBigDecimal::{as_big_decimal}

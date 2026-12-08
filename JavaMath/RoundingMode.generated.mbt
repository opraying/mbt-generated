///|
/// java: java.math.RoundingMode
/// shell: name only
pub struct RoundingMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RoundingMode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RoundingMode with fn from_jobject(obj) {
  RoundingMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for RoundingMode with fn static_class_name() {
  Some(b"java/math/RoundingMode")
}

///|
pub impl Eq for RoundingMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RoundingMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RoundingMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RoundingMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RoundingMode with Eq::{equal, not_equal}

///|
pub extend RoundingMode with Hash::{hash_combine, hash}

///|
pub extend RoundingMode with Show::{output, to_string}

///|
pub impl @debug.Debug for RoundingMode with fn to_repr(self) {
  @debug.Repr::opaque_("RoundingMode", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RoundingMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsRoundingMode {
  fn as_rounding_mode(Self) -> RoundingMode
}

///|
pub impl IsRoundingMode for RoundingMode with fn as_rounding_mode(self) {
  self
}

///|
pub extend RoundingMode with IsRoundingMode::{as_rounding_mode}

///|
/// java: java.math.BigInteger
/// shell: name only
pub struct BigInteger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BigInteger with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BigInteger with fn from_jobject(obj) {
  BigInteger(obj)
}

///|
pub impl @JniRuntime.JavaObject for BigInteger with fn static_class_name() {
  Some(b"java/math/BigInteger")
}

///|
pub impl Eq for BigInteger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BigInteger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BigInteger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BigInteger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BigInteger with Eq::{equal, not_equal}

///|
pub extend BigInteger with Hash::{hash_combine, hash}

///|
pub extend BigInteger with Show::{output, to_string}

///|
pub impl @debug.Debug for BigInteger with fn to_repr(self) {
  @debug.Repr::opaque_("BigInteger", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BigInteger with @debug.Debug::{to_repr}

///|
pub(open) trait IsBigInteger {
  fn as_big_integer(Self) -> BigInteger
}

///|
pub impl IsBigInteger for BigInteger with fn as_big_integer(self) {
  self
}

///|
pub extend BigInteger with IsBigInteger::{as_big_integer}

///|
/// java: kotlin.Pair
/// shell: name only
pub struct Pair[A, B](@JniRuntime.JObject)

///|
pub impl[A, B] @JniRuntime.JavaObject for Pair[A, B] with fn as_jobject(self) {
  self.0
}

///|
pub impl[A, B] @JniRuntime.JavaObject for Pair[A, B] with fn from_jobject(obj) {
  Pair(obj)
}

///|
pub impl[A, B] @JniRuntime.JavaObject for Pair[A, B] with fn static_class_name() {
  Some(b"kotlin/Pair")
}

///|
pub impl[A, B] Eq for Pair[A, B] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[A, B] Hash for Pair[A, B] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[A, B] Show for Pair[A, B] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Pair with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Pair with Eq::{equal, not_equal}

///|
pub extend Pair with Hash::{hash_combine, hash}

///|
pub extend Pair with Show::{output, to_string}

///|
pub impl[A, B] @debug.Debug for Pair[A, B] with fn to_repr(self) {
  @debug.Repr::opaque_("Pair", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Pair with @debug.Debug::{to_repr}

///|
pub(open) trait IsPair {
  fn as_pair(Self) -> Pair[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[A, B] IsPair for Pair[A, B] with fn as_pair(self) {
  Pair::from_jobject(self.0)
}

///|
pub extend Pair with IsPair::{as_pair}

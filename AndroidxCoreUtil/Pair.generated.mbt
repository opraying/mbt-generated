///|
/// java: androidx.core.util.Pair
/// shell: name only
pub struct Pair[F, S](@JniRuntime.JObject)

///|
pub impl[F, S] @JniRuntime.JavaObject for Pair[F, S] with fn as_jobject(self) {
  self.0
}

///|
pub impl[F, S] @JniRuntime.JavaObject for Pair[F, S] with fn from_jobject(obj) {
  Pair(obj)
}

///|
pub impl[F, S] @JniRuntime.JavaObject for Pair[F, S] with fn static_class_name() {
  Some(b"androidx/core/util/Pair")
}

///|
pub impl[F, S] Eq for Pair[F, S] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[F, S] Hash for Pair[F, S] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[F, S] Show for Pair[F, S] with fn output(self, logger) {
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
pub impl[F, S] @debug.Debug for Pair[F, S] with fn to_repr(self) {
  @debug.Repr::opaque_("Pair", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Pair with @debug.Debug::{to_repr}

///|
pub(open) trait IsPair {
  fn as_pair(Self) -> Pair[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[F, S] IsPair for Pair[F, S] with fn as_pair(self) {
  Pair::from_jobject(self.0)
}

///|
pub extend Pair with IsPair::{as_pair}

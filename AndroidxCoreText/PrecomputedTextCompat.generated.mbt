///|
/// java: androidx.core.text.PrecomputedTextCompat
/// shell: name only
pub struct PrecomputedTextCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrecomputedTextCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrecomputedTextCompat with fn from_jobject(
  obj,
) {
  PrecomputedTextCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrecomputedTextCompat with fn static_class_name() {
  Some(b"androidx/core/text/PrecomputedTextCompat")
}

///|
pub impl Eq for PrecomputedTextCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrecomputedTextCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrecomputedTextCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrecomputedTextCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrecomputedTextCompat with Eq::{equal, not_equal}

///|
pub extend PrecomputedTextCompat with Hash::{hash_combine, hash}

///|
pub extend PrecomputedTextCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PrecomputedTextCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrecomputedTextCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrecomputedTextCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrecomputedTextCompat {
  fn as_precomputed_text_compat(Self) -> PrecomputedTextCompat
}

///|
pub impl IsPrecomputedTextCompat for PrecomputedTextCompat with fn as_precomputed_text_compat(
  self,
) {
  self
}

///|
pub extend PrecomputedTextCompat with IsPrecomputedTextCompat::{
  as_precomputed_text_compat,
}

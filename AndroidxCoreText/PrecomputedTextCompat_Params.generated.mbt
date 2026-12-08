///|
/// java: androidx.core.text.PrecomputedTextCompat$Params
/// shell: name only
pub struct PrecomputedTextCompat_Params(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrecomputedTextCompat_Params with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrecomputedTextCompat_Params with fn from_jobject(
  obj,
) {
  PrecomputedTextCompat_Params(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrecomputedTextCompat_Params with fn static_class_name() {
  Some(b"androidx/core/text/PrecomputedTextCompat$Params")
}

///|
pub impl Eq for PrecomputedTextCompat_Params with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrecomputedTextCompat_Params with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrecomputedTextCompat_Params with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrecomputedTextCompat_Params with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrecomputedTextCompat_Params with Eq::{equal, not_equal}

///|
pub extend PrecomputedTextCompat_Params with Hash::{hash_combine, hash}

///|
pub extend PrecomputedTextCompat_Params with Show::{output, to_string}

///|
pub impl @debug.Debug for PrecomputedTextCompat_Params with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrecomputedTextCompat_Params",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrecomputedTextCompat_Params with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrecomputedTextCompat_Params {
  fn as_precomputed_text_compat_params(Self) -> PrecomputedTextCompat_Params
}

///|
pub impl IsPrecomputedTextCompat_Params for PrecomputedTextCompat_Params with fn as_precomputed_text_compat_params(
  self,
) {
  self
}

///|
pub extend PrecomputedTextCompat_Params with IsPrecomputedTextCompat_Params::{
  as_precomputed_text_compat_params,
}

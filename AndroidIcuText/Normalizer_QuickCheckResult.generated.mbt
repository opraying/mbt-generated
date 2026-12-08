///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer.QuickCheckResult>
/// java: android.icu.text.Normalizer$QuickCheckResult
pub struct Normalizer_QuickCheckResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Normalizer_QuickCheckResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Normalizer_QuickCheckResult with fn from_jobject(
  obj,
) {
  Normalizer_QuickCheckResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for Normalizer_QuickCheckResult with fn static_class_name() {
  Some(b"android/icu/text/Normalizer$QuickCheckResult")
}

///|
pub impl Eq for Normalizer_QuickCheckResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Normalizer_QuickCheckResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Normalizer_QuickCheckResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Normalizer_QuickCheckResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Normalizer_QuickCheckResult with Eq::{equal, not_equal}

///|
pub extend Normalizer_QuickCheckResult with Hash::{hash_combine, hash}

///|
pub extend Normalizer_QuickCheckResult with Show::{output, to_string}

///|
pub impl @debug.Debug for Normalizer_QuickCheckResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Normalizer_QuickCheckResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Normalizer_QuickCheckResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsNormalizer_QuickCheckResult {
  fn as_normalizer_quick_check_result(Self) -> Normalizer_QuickCheckResult
}

///|
pub impl IsNormalizer_QuickCheckResult for Normalizer_QuickCheckResult with fn as_normalizer_quick_check_result(
  self,
) {
  self
}

///|
pub extend Normalizer_QuickCheckResult with IsNormalizer_QuickCheckResult::{
  as_normalizer_quick_check_result,
}

///|
pub impl @JavaLang.IsObject for Normalizer_QuickCheckResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Normalizer_QuickCheckResult with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Normalizer_QuickCheckResult::cast(
  obj : T,
) -> Normalizer_QuickCheckResult? {
  @JniRuntime.cast(obj.as_jobject())
}

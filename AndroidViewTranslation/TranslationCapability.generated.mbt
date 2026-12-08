///|
/// java: android.view.translation.TranslationCapability
/// shell: name only
pub struct TranslationCapability(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TranslationCapability with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TranslationCapability with fn from_jobject(
  obj,
) {
  TranslationCapability(obj)
}

///|
pub impl @JniRuntime.JavaObject for TranslationCapability with fn static_class_name() {
  Some(b"android/view/translation/TranslationCapability")
}

///|
pub impl Eq for TranslationCapability with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TranslationCapability with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TranslationCapability with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TranslationCapability with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TranslationCapability with Eq::{equal, not_equal}

///|
pub extend TranslationCapability with Hash::{hash_combine, hash}

///|
pub extend TranslationCapability with Show::{output, to_string}

///|
pub impl @debug.Debug for TranslationCapability with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TranslationCapability",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TranslationCapability with @debug.Debug::{to_repr}

///|
pub(open) trait IsTranslationCapability {
  fn as_translation_capability(Self) -> TranslationCapability
}

///|
pub impl IsTranslationCapability for TranslationCapability with fn as_translation_capability(
  self,
) {
  self
}

///|
pub extend TranslationCapability with IsTranslationCapability::{
  as_translation_capability,
}

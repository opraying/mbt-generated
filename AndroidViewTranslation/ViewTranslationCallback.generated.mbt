///|
/// java: android.view.translation.ViewTranslationCallback
/// shell: name only
pub struct ViewTranslationCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTranslationCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTranslationCallback with fn from_jobject(
  obj,
) {
  ViewTranslationCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTranslationCallback with fn static_class_name() {
  Some(b"android/view/translation/ViewTranslationCallback")
}

///|
pub impl Eq for ViewTranslationCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTranslationCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTranslationCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTranslationCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTranslationCallback with Eq::{equal, not_equal}

///|
pub extend ViewTranslationCallback with Hash::{hash_combine, hash}

///|
pub extend ViewTranslationCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewTranslationCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewTranslationCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTranslationCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTranslationCallback {
  fn as_view_translation_callback(Self) -> ViewTranslationCallback
}

///|
pub impl IsViewTranslationCallback for ViewTranslationCallback with fn as_view_translation_callback(
  self,
) {
  self
}

///|
pub extend ViewTranslationCallback with IsViewTranslationCallback::{
  as_view_translation_callback,
}

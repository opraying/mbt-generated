///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/PreviewableHandwritingGesture>
/// java: android.view.inputmethod.PreviewableHandwritingGesture
pub struct PreviewableHandwritingGesture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreviewableHandwritingGesture with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreviewableHandwritingGesture with fn from_jobject(
  obj,
) {
  PreviewableHandwritingGesture(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreviewableHandwritingGesture with fn static_class_name() {
  Some(b"android/view/inputmethod/PreviewableHandwritingGesture")
}

///|
pub impl Eq for PreviewableHandwritingGesture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreviewableHandwritingGesture with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreviewableHandwritingGesture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreviewableHandwritingGesture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreviewableHandwritingGesture with Eq::{equal, not_equal}

///|
pub extend PreviewableHandwritingGesture with Hash::{hash_combine, hash}

///|
pub extend PreviewableHandwritingGesture with Show::{output, to_string}

///|
pub impl @debug.Debug for PreviewableHandwritingGesture with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreviewableHandwritingGesture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreviewableHandwritingGesture with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreviewableHandwritingGesture {
  fn as_previewable_handwriting_gesture(Self) -> PreviewableHandwritingGesture
}

///|
pub impl IsPreviewableHandwritingGesture for PreviewableHandwritingGesture with fn as_previewable_handwriting_gesture(
  self,
) {
  self
}

///|
pub extend PreviewableHandwritingGesture with IsPreviewableHandwritingGesture::{
  as_previewable_handwriting_gesture,
}

///|
pub impl IsHandwritingGesture for PreviewableHandwritingGesture with fn as_handwriting_gesture(
  self,
) {
  HandwritingGesture::from_jobject(self.0)
}

///|
pub extend PreviewableHandwritingGesture with IsHandwritingGesture::{
  as_handwriting_gesture,
}

///|
pub impl @JavaLang.IsObject for PreviewableHandwritingGesture with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreviewableHandwritingGesture with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] PreviewableHandwritingGesture::cast(
  obj : T,
) -> PreviewableHandwritingGesture? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#getFallbackText()>
pub fn PreviewableHandwritingGesture::fallback_text(
  self : PreviewableHandwritingGesture,
) -> String? raise @JniRuntime.JniError {
  self.as_handwriting_gesture().fallback_text()
}

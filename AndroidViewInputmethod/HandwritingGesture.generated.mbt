///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture>
/// java: android.view.inputmethod.HandwritingGesture
pub struct HandwritingGesture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HandwritingGesture with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HandwritingGesture with fn from_jobject(obj) {
  HandwritingGesture(obj)
}

///|
pub impl @JniRuntime.JavaObject for HandwritingGesture with fn static_class_name() {
  Some(b"android/view/inputmethod/HandwritingGesture")
}

///|
pub impl Eq for HandwritingGesture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HandwritingGesture with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HandwritingGesture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HandwritingGesture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HandwritingGesture with Eq::{equal, not_equal}

///|
pub extend HandwritingGesture with Hash::{hash_combine, hash}

///|
pub extend HandwritingGesture with Show::{output, to_string}

///|
pub impl @debug.Debug for HandwritingGesture with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HandwritingGesture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HandwritingGesture with @debug.Debug::{to_repr}

///|
pub(open) trait IsHandwritingGesture {
  fn as_handwriting_gesture(Self) -> HandwritingGesture
}

///|
pub impl IsHandwritingGesture for HandwritingGesture with fn as_handwriting_gesture(
  self,
) {
  self
}

///|
pub extend HandwritingGesture with IsHandwritingGesture::{
  as_handwriting_gesture,
}

///|
pub impl @JavaLang.IsObject for HandwritingGesture with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HandwritingGesture with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#GRANULARITY_CHARACTER>
pub const HandwritingGesture_GRANULARITY_CHARACTER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#GRANULARITY_WORD>
pub const HandwritingGesture_GRANULARITY_WORD : Int32 = 1

///|
let m_handwriting_gesture__fallback_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/HandwritingGesture", b"getFallbackText", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#getFallbackText()>
pub fn HandwritingGesture::fallback_text(
  self : HandwritingGesture,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_handwriting_gesture__fallback_text.invoke_string_0(self.0)
  value
}

///|
pub fn HandwritingGesture::fallback_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] HandwritingGesture::cast(
  obj : T,
) -> HandwritingGesture? {
  @JniRuntime.cast(obj.as_jobject())
}

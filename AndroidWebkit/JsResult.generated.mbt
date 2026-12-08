///|
/// An instance of this class is passed as a parameter in various `WebChromeClient` action notifications.
/// Docs: <https://developer.android.com/reference/android/webkit/JsResult>
/// java: android.webkit.JsResult
pub struct JsResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JsResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JsResult with fn from_jobject(obj) {
  JsResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for JsResult with fn static_class_name() {
  Some(b"android/webkit/JsResult")
}

///|
pub impl Eq for JsResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JsResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JsResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JsResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JsResult with Eq::{equal, not_equal}

///|
pub extend JsResult with Hash::{hash_combine, hash}

///|
pub extend JsResult with Show::{output, to_string}

///|
pub impl @debug.Debug for JsResult with fn to_repr(self) {
  @debug.Repr::opaque_("JsResult", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JsResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsJsResult {
  fn as_js_result(Self) -> JsResult
}

///|
pub impl IsJsResult for JsResult with fn as_js_result(self) {
  self
}

///|
pub extend JsResult with IsJsResult::{as_js_result}

///|
pub impl @JavaLang.IsObject for JsResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JsResult with @JavaLang.IsObject::{as_object}

///|
let m_js_result__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/JsResult", b"cancel", b"()V", false,
)

///|
/// Handle the result if the user cancelled the dialog.
/// Docs: <https://developer.android.com/reference/android/webkit/JsResult#cancel()>
pub fn JsResult::cancel(self : JsResult) -> Unit {
  m_js_result__cancel.invoke_void_0(self.0)
}

///|
let m_js_result__confirm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/JsResult", b"confirm", b"()V", false,
)

///|
/// Handle a confirmation response from the user.
/// Docs: <https://developer.android.com/reference/android/webkit/JsResult#confirm()>
pub fn JsResult::confirm(self : JsResult) -> Unit {
  m_js_result__confirm.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] JsResult::cast(obj : T) -> JsResult? {
  @JniRuntime.cast(obj.as_jobject())
}

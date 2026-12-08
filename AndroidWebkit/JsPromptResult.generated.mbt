///|
/// Public class for handling JavaScript prompt requests.
/// Docs: <https://developer.android.com/reference/android/webkit/JsPromptResult>
/// java: android.webkit.JsPromptResult
pub struct JsPromptResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JsPromptResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JsPromptResult with fn from_jobject(obj) {
  JsPromptResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for JsPromptResult with fn static_class_name() {
  Some(b"android/webkit/JsPromptResult")
}

///|
pub impl Eq for JsPromptResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JsPromptResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JsPromptResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JsPromptResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JsPromptResult with Eq::{equal, not_equal}

///|
pub extend JsPromptResult with Hash::{hash_combine, hash}

///|
pub extend JsPromptResult with Show::{output, to_string}

///|
pub impl @debug.Debug for JsPromptResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "JsPromptResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend JsPromptResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsJsPromptResult {
  fn as_js_prompt_result(Self) -> JsPromptResult
}

///|
pub impl IsJsPromptResult for JsPromptResult with fn as_js_prompt_result(self) {
  self
}

///|
pub extend JsPromptResult with IsJsPromptResult::{as_js_prompt_result}

///|
pub impl IsJsResult for JsPromptResult with fn as_js_result(self) {
  JsResult::from_jobject(self.0)
}

///|
pub extend JsPromptResult with IsJsResult::{as_js_result}

///|
pub impl @JavaLang.IsObject for JsPromptResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JsPromptResult with @JavaLang.IsObject::{as_object}

///|
let m_js_prompt_result__confirm_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/JsPromptResult", b"confirm", b"(Ljava/lang/String;)V", false,
)

///|
/// Handle a confirmation response from the user.
/// Docs: <https://developer.android.com/reference/android/webkit/JsPromptResult#confirm(java.lang.String)>
pub fn JsPromptResult::confirm_string(
  self : JsPromptResult,
  result : String,
) -> Unit {
  let args = m_js_prompt_result__confirm_string.borrow_args(1)
  args.set_string(0, result)
  m_js_prompt_result__confirm_string.invoke_void(self.0, args)
  args.drop_locals()
  m_js_prompt_result__confirm_string.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] JsPromptResult::cast(
  obj : T,
) -> JsPromptResult? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Handle the result if the user cancelled the dialog.
/// Docs: <https://developer.android.com/reference/android/webkit/JsResult#cancel()>
pub fn JsPromptResult::cancel(self : JsPromptResult) -> Unit {
  self.as_js_result().cancel()
}

///|
/// Handle a confirmation response from the user.
/// Docs: <https://developer.android.com/reference/android/webkit/JsResult#confirm()>
pub fn JsPromptResult::confirm(self : JsPromptResult) -> Unit {
  self.as_js_result().confirm()
}

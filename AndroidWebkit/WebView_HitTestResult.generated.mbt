/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult>
/// java: android.webkit.WebView$HitTestResult
pub struct WebView_HitTestResult(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WebView_HitTestResult with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WebView_HitTestResult with from_jobject(obj) {
  WebView_HitTestResult(obj)
}

pub impl @JniRuntime.JavaObject for WebView_HitTestResult with static_class_name() {
  Some(b"android/webkit/WebView$HitTestResult")
}

pub impl Eq for WebView_HitTestResult with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WebView_HitTestResult with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WebView_HitTestResult with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WebView_HitTestResult with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WebView_HitTestResult with Eq::{equal, not_equal}

pub extend WebView_HitTestResult with Hash::{hash_combine, hash}

pub extend WebView_HitTestResult with Show::{output, to_string}

pub impl @debug.Debug for WebView_HitTestResult with to_repr(self) {
  @debug.Repr::opaque_("WebView_HitTestResult", @debug.Repr::literal(self.0.to_string()))
}

pub extend WebView_HitTestResult with @debug.Debug::{to_repr}

pub(open) trait IsWebView_HitTestResult {
  as_web_view_hit_test_result(Self) -> WebView_HitTestResult
}

pub impl IsWebView_HitTestResult for WebView_HitTestResult with as_web_view_hit_test_result(self) {
  self
}

pub extend WebView_HitTestResult with IsWebView_HitTestResult::{as_web_view_hit_test_result}

pub impl @JavaLang.IsObject for WebView_HitTestResult with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WebView_HitTestResult with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#ANCHOR_TYPE>
pub const WebView_HitTestResult_ANCHOR_TYPE : Int = 1

/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#EDIT_TEXT_TYPE>
pub const WebView_HitTestResult_EDIT_TEXT_TYPE : Int = 9

/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#EMAIL_TYPE>
pub const WebView_HitTestResult_EMAIL_TYPE : Int = 4

/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#GEO_TYPE>
pub const WebView_HitTestResult_GEO_TYPE : Int = 3

/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#IMAGE_ANCHOR_TYPE>
pub const WebView_HitTestResult_IMAGE_ANCHOR_TYPE : Int = 6

/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#IMAGE_TYPE>
pub const WebView_HitTestResult_IMAGE_TYPE : Int = 5

/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#PHONE_TYPE>
pub const WebView_HitTestResult_PHONE_TYPE : Int = 2

/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#SRC_ANCHOR_TYPE>
pub const WebView_HitTestResult_SRC_ANCHOR_TYPE : Int = 7

/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#SRC_IMAGE_ANCHOR_TYPE>
pub const WebView_HitTestResult_SRC_IMAGE_ANCHOR_TYPE : Int = 8

/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#UNKNOWN_TYPE>
pub const WebView_HitTestResult_UNKNOWN_TYPE : Int = 0

let m_web_view_hit_test_result__extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/webkit/WebView$HitTestResult", b"getExtra", b"()Ljava/lang/String;", false)
/// Gets additional type-dependant information about the result.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#getExtra()>
pub fn WebView_HitTestResult::extra(self : WebView_HitTestResult) -> String? {
  let value = m_web_view_hit_test_result__extra.invoke_string_0(self.0)
  value
}

let m_web_view_hit_test_result__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/webkit/WebView$HitTestResult", b"getType", b"()I", false)
/// Gets the type of the hit test result.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.HitTestResult#getType()>
pub fn WebView_HitTestResult::get_type(self : WebView_HitTestResult) -> Int {
  let value = m_web_view_hit_test_result__get_type.invoke_i32_0(self.0)
  value
}

pub fn[T : @JniRuntime.JavaObject] WebView_HitTestResult::cast(obj : T) -> WebView_HitTestResult? {
  @JniRuntime.cast(obj.as_jobject())
}


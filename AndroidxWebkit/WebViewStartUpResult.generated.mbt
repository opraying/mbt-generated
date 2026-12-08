///|
/// Result object associated with `androidx.webkit.WebViewCompat.WebViewStartUpCallback#onSuccess(WebViewStartUpResult)`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpResult>
/// java: androidx.webkit.WebViewStartUpResult
pub struct WebViewStartUpResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewStartUpResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewStartUpResult with fn from_jobject(
  obj,
) {
  WebViewStartUpResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewStartUpResult with fn static_class_name() {
  Some(b"androidx/webkit/WebViewStartUpResult")
}

///|
pub impl Eq for WebViewStartUpResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewStartUpResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewStartUpResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewStartUpResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewStartUpResult with Eq::{equal, not_equal}

///|
pub extend WebViewStartUpResult with Hash::{hash_combine, hash}

///|
pub extend WebViewStartUpResult with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewStartUpResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewStartUpResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewStartUpResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewStartUpResult {
  fn as_web_view_start_up_result(Self) -> WebViewStartUpResult
}

///|
pub impl IsWebViewStartUpResult for WebViewStartUpResult with fn as_web_view_start_up_result(
  self,
) {
  self
}

///|
pub extend WebViewStartUpResult with IsWebViewStartUpResult::{
  as_web_view_start_up_result,
}

///|
pub impl @JavaLang.IsObject for WebViewStartUpResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewStartUpResult with @JavaLang.IsObject::{as_object}

///|
let m_web_view_start_up_result__max_time_per_task_in_ui_thread_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpResult", b"getMaxTimePerTaskInUiThreadMillis",
  b"()Ljava/lang/Long;", false,
)

///|
/// The maximum time taken by a task among all the tasks associated with WebView startup in the UI thread.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpResult#getMaxTimePerTaskInUiThreadMillis()>
pub fn WebViewStartUpResult::max_time_per_task_in_ui_thread_millis(
  self : WebViewStartUpResult,
) -> @JavaLang.Long? {
  let value = m_web_view_start_up_result__max_time_per_task_in_ui_thread_millis.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_web_view_start_up_result__non_ui_thread_blocking_start_up_locations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpResult", b"getNonUiThreadBlockingStartUpLocations",
  b"()Ljava/util/List;", false,
)

///|
/// Code locations where WebView startup blocked a non-UI thread.
/// signature: ()Ljava/util/List<Landroidx/webkit/StartUpLocation;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpResult#getNonUiThreadBlockingStartUpLocations()>
pub fn WebViewStartUpResult::non_ui_thread_blocking_start_up_locations(
  self : WebViewStartUpResult,
) -> @JavaUtil.List[StartUpLocation]? {
  let value = m_web_view_start_up_result__non_ui_thread_blocking_start_up_locations.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_web_view_start_up_result__total_time_in_ui_thread_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpResult", b"getTotalTimeInUiThreadMillis", b"()Ljava/lang/Long;",
  false,
)

///|
/// The total time WebView startup took on the UI thread.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpResult#getTotalTimeInUiThreadMillis()>
pub fn WebViewStartUpResult::total_time_in_ui_thread_millis(
  self : WebViewStartUpResult,
) -> @JavaLang.Long? {
  let value = m_web_view_start_up_result__total_time_in_ui_thread_millis.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Long::from_jobject(obj))
  }
}

///|
let m_web_view_start_up_result__ui_thread_blocking_start_up_locations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpResult", b"getUiThreadBlockingStartUpLocations",
  b"()Ljava/util/List;", false,
)

///|
/// Code locations where WebView startup completely blocked the UI thread.
/// signature: ()Ljava/util/List<Landroidx/webkit/StartUpLocation;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpResult#getUiThreadBlockingStartUpLocations()>
pub fn WebViewStartUpResult::ui_thread_blocking_start_up_locations(
  self : WebViewStartUpResult,
) -> @JavaUtil.List[StartUpLocation]? {
  let value = m_web_view_start_up_result__ui_thread_blocking_start_up_locations.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewStartUpResult::cast(
  obj : T,
) -> WebViewStartUpResult? {
  @JniRuntime.cast(obj.as_jobject())
}

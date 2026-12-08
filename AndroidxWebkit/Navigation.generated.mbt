///|
/// The Navigation instance passed by `NavigationListener`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation>
/// java: androidx.webkit.Navigation
pub struct Navigation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Navigation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Navigation with fn from_jobject(obj) {
  Navigation(obj)
}

///|
pub impl @JniRuntime.JavaObject for Navigation with fn static_class_name() {
  Some(b"androidx/webkit/Navigation")
}

///|
pub impl Eq for Navigation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Navigation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Navigation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Navigation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Navigation with Eq::{equal, not_equal}

///|
pub extend Navigation with Hash::{hash_combine, hash}

///|
pub extend Navigation with Show::{output, to_string}

///|
pub impl @debug.Debug for Navigation with fn to_repr(self) {
  @debug.Repr::opaque_("Navigation", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Navigation with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigation {
  fn as_navigation(Self) -> Navigation
}

///|
pub impl IsNavigation for Navigation with fn as_navigation(self) {
  self
}

///|
pub extend Navigation with IsNavigation::{as_navigation}

///|
pub impl @JavaLang.IsObject for Navigation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Navigation with @JavaLang.IsObject::{as_object}

///|
let m_navigation__did_commit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"didCommit", b"()Z", false,
)

///|
/// Indicates whether the navigation committed (i.e., did not get aborted/return 204/etc).
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#didCommit()>
pub fn Navigation::did_commit(self : Navigation) -> Bool {
  let value = m_navigation__did_commit.invoke_bool_0(self.0)
  value
}

///|
let m_navigation__did_commit_error_page : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"didCommitErrorPage", b"()Z", false,
)

///|
/// Indicates whether the navigation committed an error page.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#didCommitErrorPage()>
pub fn Navigation::did_commit_error_page(self : Navigation) -> Bool {
  let value = m_navigation__did_commit_error_page.invoke_bool_0(self.0)
  value
}

///|
let m_navigation__for_invocation_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"forInvocationHandler", b"(Ljava/lang/reflect/InvocationHandler;)Landroidx/webkit/Navigation;",
  true,
)

///|
/// Factory method that returns the Navigation associated with the given invocationHandler.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#forInvocationHandler(java.lang.reflect.InvocationHandler)>
pub fn[T : @JavaLangReflect.IsInvocationHandler] Navigation::for_invocation_handler(
  invocation_handler : T,
) -> Navigation {
  let value = m_navigation__for_invocation_handler.invoke_static_obj_obj(
    invocation_handler.as_invocation_handler().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Navigation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Navigation::from_jobject(obj)
  }
}

///|
let m_navigation__is_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"isBack", b"()Z", false,
)

///|
/// Indicates whether the navigation is a history back navigation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#isBack()>
pub fn Navigation::is_back(self : Navigation) -> Bool {
  let value = m_navigation__is_back.invoke_bool_0(self.0)
  value
}

///|
let m_navigation__is_forward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"isForward", b"()Z", false,
)

///|
/// Indicates whether the navigation is a history forward navigation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#isForward()>
pub fn Navigation::is_forward(self : Navigation) -> Bool {
  let value = m_navigation__is_forward.invoke_bool_0(self.0)
  value
}

///|
let m_navigation__is_history : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"isHistory", b"()Z", false,
)

///|
/// Indicates whether the navigation is a history navigation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#isHistory()>
pub fn Navigation::is_history(self : Navigation) -> Bool {
  let value = m_navigation__is_history.invoke_bool_0(self.0)
  value
}

///|
let m_navigation__is_reload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"isReload", b"()Z", false,
)

///|
/// Indicates whether the navigation is a reload navigation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#isReload()>
pub fn Navigation::is_reload(self : Navigation) -> Bool {
  let value = m_navigation__is_reload.invoke_bool_0(self.0)
  value
}

///|
let m_navigation__is_restore : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"isRestore", b"()Z", false,
)

///|
/// Indicates whether the navigation is a restore navigation after calling `WebView#restoreState(Bundle)`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#isRestore()>
pub fn Navigation::is_restore(self : Navigation) -> Bool {
  let value = m_navigation__is_restore.invoke_bool_0(self.0)
  value
}

///|
let m_navigation__is_same_document : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"isSameDocument", b"()Z", false,
)

///|
/// Indicates whether the navigation is a same-document navigation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#isSameDocument()>
pub fn Navigation::is_same_document(self : Navigation) -> Bool {
  let value = m_navigation__is_same_document.invoke_bool_0(self.0)
  value
}

///|
let m_navigation__page : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"getPage", b"()Landroidx/webkit/Page;", false,
)

///|
/// Returns the Page that the navigation commits into.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#getPage()>
pub fn Navigation::page(self : Navigation) -> Page? {
  let value = m_navigation__page.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Page::from_jobject(obj))
  }
}

///|
let m_navigation__status_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"getStatusCode", b"()I", false,
)

///|
/// Returns the status code received by the navigation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#getStatusCode()>
pub fn Navigation::status_code(self : Navigation) -> Int32 {
  let value = m_navigation__status_code.invoke_i32_0(self.0)
  value
}

///|
let m_navigation__url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"getUrl", b"()Ljava/lang/String;", false,
)

///|
/// Returns the URL of this navigation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#getUrl()>
pub fn Navigation::url(self : Navigation) -> String {
  let value = m_navigation__url.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_navigation__was_initiated_by_page : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"wasInitiatedByPage", b"()Z", false,
)

///|
/// Indicates whether the navigation is initiated by the page/renderer (e.g., link clicks, JS script) instead of the browser/app (e.g., loadUrl calls).
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#wasInitiatedByPage()>
pub fn Navigation::was_initiated_by_page(self : Navigation) -> Bool {
  let value = m_navigation__was_initiated_by_page.invoke_bool_0(self.0)
  value
}

///|
let m_navigation__web_resource_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Navigation", b"getWebResourceError", b"()Landroidx/webkit/WebResourceErrorCompat;",
  false,
)

///|
/// Navigation error information for the navigation load.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Navigation#getWebResourceError()>
pub fn Navigation::web_resource_error(
  self : Navigation,
) -> WebResourceErrorCompat? {
  let value = m_navigation__web_resource_error.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebResourceErrorCompat::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Navigation::cast(obj : T) -> Navigation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// A fragment that displays a WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewFragment>
/// java: android.webkit.WebViewFragment
pub struct WebViewFragment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewFragment with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewFragment with fn from_jobject(obj) {
  WebViewFragment(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewFragment with fn static_class_name() {
  Some(b"android/webkit/WebViewFragment")
}

///|
pub impl Eq for WebViewFragment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewFragment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewFragment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewFragment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewFragment with Eq::{equal, not_equal}

///|
pub extend WebViewFragment with Hash::{hash_combine, hash}

///|
pub extend WebViewFragment with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewFragment with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewFragment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewFragment with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewFragment {
  fn as_web_view_fragment(Self) -> WebViewFragment
}

///|
pub impl IsWebViewFragment for WebViewFragment with fn as_web_view_fragment(
  self,
) {
  self
}

///|
pub extend WebViewFragment with IsWebViewFragment::{as_web_view_fragment}

///|
pub fn WebViewFragment::as_fragment(
  self : WebViewFragment,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @AndroidContent.IsComponentCallbacks for WebViewFragment with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend WebViewFragment with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for WebViewFragment with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend WebViewFragment with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for WebViewFragment with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend WebViewFragment with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @JavaLang.IsObject for WebViewFragment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewFragment with @JavaLang.IsObject::{as_object}

///|
let m_web_view_fragment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewFragment", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewFragment#WebViewFragment()>
pub fn WebViewFragment::new() -> WebViewFragment {
  let made = m_web_view_fragment__new.invoke_new_0()
  match made {
    Some(obj) => WebViewFragment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewFragment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view_fragment__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewFragment", b"onCreateView", b"(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;",
  false,
)

///|
/// Called to instantiate the view.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewFragment#onCreateView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] WebViewFragment::on_create_view(
  self : WebViewFragment,
  inflater : T0,
  container : T1,
  saved_instance_state : T2,
) -> @AndroidView.View? {
  let args = m_web_view_fragment__on_create_view.borrow_args(3)
  let held0 = inflater.as_layout_inflater().as_jobject()
  args.set_obj(0, held0)
  let held1 = container.as_view_group().as_jobject()
  args.set_obj(1, held1)
  let held2 = saved_instance_state.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_web_view_fragment__on_create_view.invoke_obj(self.0, args)
  m_web_view_fragment__on_create_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_web_view_fragment__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewFragment", b"onDestroy", b"()V", false,
)

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewFragment#onDestroy()>
pub fn WebViewFragment::on_destroy(self : WebViewFragment) -> Unit {
  m_web_view_fragment__on_destroy.invoke_void_0(self.0)
}

///|
let m_web_view_fragment__on_destroy_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewFragment", b"onDestroyView", b"()V", false,
)

///|
/// Called when the WebView has been detached from the fragment.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewFragment#onDestroyView()>
pub fn WebViewFragment::on_destroy_view(self : WebViewFragment) -> Unit {
  m_web_view_fragment__on_destroy_view.invoke_void_0(self.0)
}

///|
let m_web_view_fragment__on_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewFragment", b"onPause", b"()V", false,
)

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewFragment#onPause()>
pub fn WebViewFragment::on_pause(self : WebViewFragment) -> Unit {
  m_web_view_fragment__on_pause.invoke_void_0(self.0)
}

///|
let m_web_view_fragment__on_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewFragment", b"onResume", b"()V", false,
)

///|
/// Called when the fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewFragment#onResume()>
pub fn WebViewFragment::on_resume(self : WebViewFragment) -> Unit {
  m_web_view_fragment__on_resume.invoke_void_0(self.0)
}

///|
let m_web_view_fragment__web_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewFragment", b"getWebView", b"()Landroid/webkit/WebView;",
  false,
)

///|
/// Gets the WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewFragment#getWebView()>
pub fn WebViewFragment::web_view(self : WebViewFragment) -> WebView? {
  let value = m_web_view_fragment__web_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebView::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewFragment::cast(
  obj : T,
) -> WebViewFragment? {
  @JniRuntime.cast(obj.as_jobject())
}

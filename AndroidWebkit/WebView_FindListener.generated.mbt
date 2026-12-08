///|
/// Interface to listen for find results.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.FindListener>
/// java: android.webkit.WebView$FindListener
pub struct WebView_FindListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebView_FindListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebView_FindListener with fn from_jobject(
  obj,
) {
  WebView_FindListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebView_FindListener with fn static_class_name() {
  Some(b"android/webkit/WebView$FindListener")
}

///|
pub impl Eq for WebView_FindListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebView_FindListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebView_FindListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebView_FindListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebView_FindListener with Eq::{equal, not_equal}

///|
pub extend WebView_FindListener with Hash::{hash_combine, hash}

///|
pub extend WebView_FindListener with Show::{output, to_string}

///|
pub impl @debug.Debug for WebView_FindListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebView_FindListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebView_FindListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebView_FindListener {
  fn as_web_view_find_listener(Self) -> WebView_FindListener
}

///|
pub impl IsWebView_FindListener for WebView_FindListener with fn as_web_view_find_listener(
  self,
) {
  self
}

///|
pub extend WebView_FindListener with IsWebView_FindListener::{
  as_web_view_find_listener,
}

///|
pub impl @JavaLang.IsObject for WebView_FindListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebView_FindListener with @JavaLang.IsObject::{as_object}

///|
let m_web_view_find_listener__on_find_result_received : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView$FindListener", b"onFindResultReceived", b"(IIZ)V", false,
)

///|
/// Notifies the listener about progress made by a find operation.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.FindListener#onFindResultReceived(int,%20int,%20boolean)>
pub fn WebView_FindListener::on_find_result_received(
  self : WebView_FindListener,
  active_match_ordinal : Int32,
  number_of_matches : Int32,
  is_done_counting : Bool,
) -> Unit {
  let args = m_web_view_find_listener__on_find_result_received.borrow_args(3)
  args.set_i32(0, active_match_ordinal)
  args.set_i32(1, number_of_matches)
  args.set_bool(2, is_done_counting)
  m_web_view_find_listener__on_find_result_received.invoke_void(self.0, args)
  m_web_view_find_listener__on_find_result_received.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] WebView_FindListener::cast(
  obj : T,
) -> WebView_FindListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.webkit.WebView$FindListener.onFindResultReceived`.
pub fn WebView_FindListener::implement(
  on_find_result_received : (Int32, Int32, Bool) -> Unit raise?,
) -> WebView_FindListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/webkit/WebView$FindListener"],
    (__sig, __args) => {
      if __sig == "onFindResultReceived(IIZ)V" && __args.length() >= 3 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_bool(__args[2])
        on_find_result_received(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  WebView_FindListener::from_jobject(__proxy)
}

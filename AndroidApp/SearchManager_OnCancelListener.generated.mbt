///|
/// See `SearchManager#setOnCancelListener` for configuring your activity to monitor search UI state.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager.OnCancelListener>
/// java: android.app.SearchManager$OnCancelListener
pub struct SearchManager_OnCancelListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchManager_OnCancelListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchManager_OnCancelListener with fn from_jobject(
  obj,
) {
  SearchManager_OnCancelListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchManager_OnCancelListener with fn static_class_name() {
  Some(b"android/app/SearchManager$OnCancelListener")
}

///|
pub impl Eq for SearchManager_OnCancelListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchManager_OnCancelListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchManager_OnCancelListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchManager_OnCancelListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchManager_OnCancelListener with Eq::{equal, not_equal}

///|
pub extend SearchManager_OnCancelListener with Hash::{hash_combine, hash}

///|
pub extend SearchManager_OnCancelListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchManager_OnCancelListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchManager_OnCancelListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchManager_OnCancelListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchManager_OnCancelListener {
  fn as_search_manager_on_cancel_listener(Self) -> SearchManager_OnCancelListener
}

///|
pub impl IsSearchManager_OnCancelListener for SearchManager_OnCancelListener with fn as_search_manager_on_cancel_listener(
  self,
) {
  self
}

///|
pub extend SearchManager_OnCancelListener with IsSearchManager_OnCancelListener::{
  as_search_manager_on_cancel_listener,
}

///|
pub impl @JavaLang.IsObject for SearchManager_OnCancelListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchManager_OnCancelListener with @JavaLang.IsObject::{as_object}

///|
let m_search_manager_on_cancel_listener__on_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager$OnCancelListener", b"onCancel", b"()V", false,
)

///|
/// This method will be called when the search UI is canceled.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager.OnCancelListener#onCancel()>
pub fn SearchManager_OnCancelListener::on_cancel(
  self : SearchManager_OnCancelListener,
) -> Unit {
  m_search_manager_on_cancel_listener__on_cancel.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchManager_OnCancelListener::cast(
  obj : T,
) -> SearchManager_OnCancelListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.SearchManager$OnCancelListener.onCancel`.
pub fn SearchManager_OnCancelListener::implement(
  on_cancel : () -> Unit raise?,
) -> SearchManager_OnCancelListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/SearchManager$OnCancelListener"],
    (__sig, _args) => {
      if __sig == "onCancel()V" {
        on_cancel()
        None
      } else {
        None
      }
    },
  )
  SearchManager_OnCancelListener::from_jobject(__proxy)
}

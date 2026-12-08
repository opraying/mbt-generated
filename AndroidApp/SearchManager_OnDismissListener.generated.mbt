///|
/// See `SearchManager#setOnDismissListener` for configuring your activity to monitor search UI state.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager.OnDismissListener>
/// java: android.app.SearchManager$OnDismissListener
pub struct SearchManager_OnDismissListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchManager_OnDismissListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchManager_OnDismissListener with fn from_jobject(
  obj,
) {
  SearchManager_OnDismissListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchManager_OnDismissListener with fn static_class_name() {
  Some(b"android/app/SearchManager$OnDismissListener")
}

///|
pub impl Eq for SearchManager_OnDismissListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchManager_OnDismissListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchManager_OnDismissListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchManager_OnDismissListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchManager_OnDismissListener with Eq::{equal, not_equal}

///|
pub extend SearchManager_OnDismissListener with Hash::{hash_combine, hash}

///|
pub extend SearchManager_OnDismissListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchManager_OnDismissListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchManager_OnDismissListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchManager_OnDismissListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchManager_OnDismissListener {
  fn as_search_manager_on_dismiss_listener(Self) -> SearchManager_OnDismissListener
}

///|
pub impl IsSearchManager_OnDismissListener for SearchManager_OnDismissListener with fn as_search_manager_on_dismiss_listener(
  self,
) {
  self
}

///|
pub extend SearchManager_OnDismissListener with IsSearchManager_OnDismissListener::{
  as_search_manager_on_dismiss_listener,
}

///|
pub impl @JavaLang.IsObject for SearchManager_OnDismissListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchManager_OnDismissListener with @JavaLang.IsObject::{as_object}

///|
let m_search_manager_on_dismiss_listener__on_dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchManager$OnDismissListener", b"onDismiss", b"()V", false,
)

///|
/// This method will be called when the search UI is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/SearchManager.OnDismissListener#onDismiss()>
pub fn SearchManager_OnDismissListener::on_dismiss(
  self : SearchManager_OnDismissListener,
) -> Unit {
  m_search_manager_on_dismiss_listener__on_dismiss.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchManager_OnDismissListener::cast(
  obj : T,
) -> SearchManager_OnDismissListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.SearchManager$OnDismissListener.onDismiss`.
pub fn SearchManager_OnDismissListener::implement(
  on_dismiss : () -> Unit raise?,
) -> SearchManager_OnDismissListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/SearchManager$OnDismissListener"],
    (__sig, _args) => {
      if __sig == "onDismiss()V" {
        on_dismiss()
        None
      } else {
        None
      }
    },
  )
  SearchManager_OnDismissListener::from_jobject(__proxy)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.OnCloseListener>
/// java: androidx.appcompat.widget.SearchView$OnCloseListener
pub struct SearchView_OnCloseListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchView_OnCloseListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchView_OnCloseListener with fn from_jobject(
  obj,
) {
  SearchView_OnCloseListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchView_OnCloseListener with fn static_class_name() {
  Some(b"androidx/appcompat/widget/SearchView$OnCloseListener")
}

///|
pub impl Eq for SearchView_OnCloseListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchView_OnCloseListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchView_OnCloseListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchView_OnCloseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchView_OnCloseListener with Eq::{equal, not_equal}

///|
pub extend SearchView_OnCloseListener with Hash::{hash_combine, hash}

///|
pub extend SearchView_OnCloseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchView_OnCloseListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchView_OnCloseListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchView_OnCloseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchView_OnCloseListener {
  fn as_search_view_on_close_listener(Self) -> SearchView_OnCloseListener
}

///|
pub impl IsSearchView_OnCloseListener for SearchView_OnCloseListener with fn as_search_view_on_close_listener(
  self,
) {
  self
}

///|
pub extend SearchView_OnCloseListener with IsSearchView_OnCloseListener::{
  as_search_view_on_close_listener,
}

///|
pub impl @JavaLang.IsObject for SearchView_OnCloseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchView_OnCloseListener with @JavaLang.IsObject::{as_object}

///|
let m_search_view_on_close_listener__on_close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$OnCloseListener", b"onClose", b"()Z", false,
)

///|
/// The user is attempting to close the SearchView.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.OnCloseListener#onClose()>
pub fn SearchView_OnCloseListener::on_close(
  self : SearchView_OnCloseListener,
) -> Bool {
  let value = m_search_view_on_close_listener__on_close.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchView_OnCloseListener::cast(
  obj : T,
) -> SearchView_OnCloseListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.SearchView$OnCloseListener.onClose`.
pub fn SearchView_OnCloseListener::implement(
  on_close : () -> Bool raise?,
) -> SearchView_OnCloseListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/SearchView$OnCloseListener"],
    (__sig, _args) => {
      if __sig == "onClose()Z" {
        Some(@JniRuntime.box_bool(on_close()))
      } else {
        None
      }
    },
  )
  SearchView_OnCloseListener::from_jobject(__proxy)
}

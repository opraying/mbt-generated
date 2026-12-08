///|
/// Interface definition for a callback to be invoked when something in the view tree has been scrolled.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnScrollChangedListener>
/// java: android.view.ViewTreeObserver$OnScrollChangedListener
pub struct ViewTreeObserver_OnScrollChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnScrollChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnScrollChangedListener with fn from_jobject(
  obj,
) {
  ViewTreeObserver_OnScrollChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnScrollChangedListener with fn static_class_name() {
  Some(b"android/view/ViewTreeObserver$OnScrollChangedListener")
}

///|
pub impl Eq for ViewTreeObserver_OnScrollChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeObserver_OnScrollChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeObserver_OnScrollChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeObserver_OnScrollChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeObserver_OnScrollChangedListener with Eq::{equal, not_equal}

///|
pub extend ViewTreeObserver_OnScrollChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewTreeObserver_OnScrollChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewTreeObserver_OnScrollChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTreeObserver_OnScrollChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeObserver_OnScrollChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeObserver_OnScrollChangedListener {
  fn as_view_tree_observer_on_scroll_changed_listener(Self) -> ViewTreeObserver_OnScrollChangedListener
}

///|
pub impl IsViewTreeObserver_OnScrollChangedListener for ViewTreeObserver_OnScrollChangedListener with fn as_view_tree_observer_on_scroll_changed_listener(
  self,
) {
  self
}

///|
pub extend ViewTreeObserver_OnScrollChangedListener with IsViewTreeObserver_OnScrollChangedListener::{
  as_view_tree_observer_on_scroll_changed_listener,
}

///|
pub impl @JavaLang.IsObject for ViewTreeObserver_OnScrollChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeObserver_OnScrollChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_tree_observer_on_scroll_changed_listener__on_scroll_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver$OnScrollChangedListener", b"onScrollChanged", b"()V",
  false,
)

///|
/// Callback method to be invoked when something in the view tree has been scrolled.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnScrollChangedListener#onScrollChanged()>
pub fn ViewTreeObserver_OnScrollChangedListener::on_scroll_changed(
  self : ViewTreeObserver_OnScrollChangedListener,
) -> Unit {
  m_view_tree_observer_on_scroll_changed_listener__on_scroll_changed.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeObserver_OnScrollChangedListener::cast(
  obj : T,
) -> ViewTreeObserver_OnScrollChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewTreeObserver$OnScrollChangedListener.onScrollChanged`.
pub fn ViewTreeObserver_OnScrollChangedListener::implement(
  on_scroll_changed : () -> Unit raise?,
) -> ViewTreeObserver_OnScrollChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewTreeObserver$OnScrollChangedListener"],
    (__sig, _args) => {
      if __sig == "onScrollChanged()V" {
        on_scroll_changed()
        None
      } else {
        None
      }
    },
  )
  ViewTreeObserver_OnScrollChangedListener::from_jobject(__proxy)
}

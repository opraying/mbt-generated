///|
/// Interface definition for a callback to be invoked when the global layout state or the visibility of views within the view tree changes.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnGlobalLayoutListener>
/// java: android.view.ViewTreeObserver$OnGlobalLayoutListener
pub struct ViewTreeObserver_OnGlobalLayoutListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnGlobalLayoutListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnGlobalLayoutListener with fn from_jobject(
  obj,
) {
  ViewTreeObserver_OnGlobalLayoutListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnGlobalLayoutListener with fn static_class_name() {
  Some(b"android/view/ViewTreeObserver$OnGlobalLayoutListener")
}

///|
pub impl Eq for ViewTreeObserver_OnGlobalLayoutListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeObserver_OnGlobalLayoutListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeObserver_OnGlobalLayoutListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeObserver_OnGlobalLayoutListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeObserver_OnGlobalLayoutListener with Eq::{equal, not_equal}

///|
pub extend ViewTreeObserver_OnGlobalLayoutListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewTreeObserver_OnGlobalLayoutListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewTreeObserver_OnGlobalLayoutListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTreeObserver_OnGlobalLayoutListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeObserver_OnGlobalLayoutListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeObserver_OnGlobalLayoutListener {
  fn as_view_tree_observer_on_global_layout_listener(Self) -> ViewTreeObserver_OnGlobalLayoutListener
}

///|
pub impl IsViewTreeObserver_OnGlobalLayoutListener for ViewTreeObserver_OnGlobalLayoutListener with fn as_view_tree_observer_on_global_layout_listener(
  self,
) {
  self
}

///|
pub extend ViewTreeObserver_OnGlobalLayoutListener with IsViewTreeObserver_OnGlobalLayoutListener::{
  as_view_tree_observer_on_global_layout_listener,
}

///|
pub impl @JavaLang.IsObject for ViewTreeObserver_OnGlobalLayoutListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeObserver_OnGlobalLayoutListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_tree_observer_on_global_layout_listener__on_global_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver$OnGlobalLayoutListener", b"onGlobalLayout", b"()V",
  false,
)

///|
/// Callback method to be invoked when the global layout state or the visibility of views within the view tree changes
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnGlobalLayoutListener#onGlobalLayout()>
pub fn ViewTreeObserver_OnGlobalLayoutListener::on_global_layout(
  self : ViewTreeObserver_OnGlobalLayoutListener,
) -> Unit {
  m_view_tree_observer_on_global_layout_listener__on_global_layout.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeObserver_OnGlobalLayoutListener::cast(
  obj : T,
) -> ViewTreeObserver_OnGlobalLayoutListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewTreeObserver$OnGlobalLayoutListener.onGlobalLayout`.
pub fn ViewTreeObserver_OnGlobalLayoutListener::implement(
  on_global_layout : () -> Unit raise?,
) -> ViewTreeObserver_OnGlobalLayoutListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewTreeObserver$OnGlobalLayoutListener"],
    (__sig, _args) => {
      if __sig == "onGlobalLayout()V" {
        on_global_layout()
        None
      } else {
        None
      }
    },
  )
  ViewTreeObserver_OnGlobalLayoutListener::from_jobject(__proxy)
}

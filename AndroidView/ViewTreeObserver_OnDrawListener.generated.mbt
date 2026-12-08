///|
/// Interface definition for a callback to be invoked when the view tree is about to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnDrawListener>
/// java: android.view.ViewTreeObserver$OnDrawListener
pub struct ViewTreeObserver_OnDrawListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnDrawListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnDrawListener with fn from_jobject(
  obj,
) {
  ViewTreeObserver_OnDrawListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnDrawListener with fn static_class_name() {
  Some(b"android/view/ViewTreeObserver$OnDrawListener")
}

///|
pub impl Eq for ViewTreeObserver_OnDrawListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeObserver_OnDrawListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeObserver_OnDrawListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeObserver_OnDrawListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeObserver_OnDrawListener with Eq::{equal, not_equal}

///|
pub extend ViewTreeObserver_OnDrawListener with Hash::{hash_combine, hash}

///|
pub extend ViewTreeObserver_OnDrawListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewTreeObserver_OnDrawListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewTreeObserver_OnDrawListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeObserver_OnDrawListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeObserver_OnDrawListener {
  fn as_view_tree_observer_on_draw_listener(Self) -> ViewTreeObserver_OnDrawListener
}

///|
pub impl IsViewTreeObserver_OnDrawListener for ViewTreeObserver_OnDrawListener with fn as_view_tree_observer_on_draw_listener(
  self,
) {
  self
}

///|
pub extend ViewTreeObserver_OnDrawListener with IsViewTreeObserver_OnDrawListener::{
  as_view_tree_observer_on_draw_listener,
}

///|
pub impl @JavaLang.IsObject for ViewTreeObserver_OnDrawListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeObserver_OnDrawListener with @JavaLang.IsObject::{as_object}

///|
let m_view_tree_observer_on_draw_listener__on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver$OnDrawListener", b"onDraw", b"()V", false,
)

///|
/// Callback method to be invoked when the view tree is about to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnDrawListener#onDraw()>
pub fn ViewTreeObserver_OnDrawListener::on_draw(
  self : ViewTreeObserver_OnDrawListener,
) -> Unit {
  m_view_tree_observer_on_draw_listener__on_draw.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeObserver_OnDrawListener::cast(
  obj : T,
) -> ViewTreeObserver_OnDrawListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewTreeObserver$OnDrawListener.onDraw`.
pub fn ViewTreeObserver_OnDrawListener::implement(
  on_draw : () -> Unit raise?,
) -> ViewTreeObserver_OnDrawListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewTreeObserver$OnDrawListener"],
    (__sig, _args) => {
      if __sig == "onDraw()V" {
        on_draw()
        None
      } else {
        None
      }
    },
  )
  ViewTreeObserver_OnDrawListener::from_jobject(__proxy)
}

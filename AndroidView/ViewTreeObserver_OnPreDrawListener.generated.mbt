///|
/// Interface definition for a callback to be invoked when the view tree is about to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnPreDrawListener>
/// java: android.view.ViewTreeObserver$OnPreDrawListener
pub struct ViewTreeObserver_OnPreDrawListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnPreDrawListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnPreDrawListener with fn from_jobject(
  obj,
) {
  ViewTreeObserver_OnPreDrawListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnPreDrawListener with fn static_class_name() {
  Some(b"android/view/ViewTreeObserver$OnPreDrawListener")
}

///|
pub impl Eq for ViewTreeObserver_OnPreDrawListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeObserver_OnPreDrawListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeObserver_OnPreDrawListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeObserver_OnPreDrawListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeObserver_OnPreDrawListener with Eq::{equal, not_equal}

///|
pub extend ViewTreeObserver_OnPreDrawListener with Hash::{hash_combine, hash}

///|
pub extend ViewTreeObserver_OnPreDrawListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewTreeObserver_OnPreDrawListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTreeObserver_OnPreDrawListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeObserver_OnPreDrawListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeObserver_OnPreDrawListener {
  fn as_view_tree_observer_on_pre_draw_listener(Self) -> ViewTreeObserver_OnPreDrawListener
}

///|
pub impl IsViewTreeObserver_OnPreDrawListener for ViewTreeObserver_OnPreDrawListener with fn as_view_tree_observer_on_pre_draw_listener(
  self,
) {
  self
}

///|
pub extend ViewTreeObserver_OnPreDrawListener with IsViewTreeObserver_OnPreDrawListener::{
  as_view_tree_observer_on_pre_draw_listener,
}

///|
pub impl @JavaLang.IsObject for ViewTreeObserver_OnPreDrawListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeObserver_OnPreDrawListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_tree_observer_on_pre_draw_listener__on_pre_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver$OnPreDrawListener", b"onPreDraw", b"()Z", false,
)

///|
/// Callback method to be invoked when the view tree is about to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnPreDrawListener#onPreDraw()>
pub fn ViewTreeObserver_OnPreDrawListener::on_pre_draw(
  self : ViewTreeObserver_OnPreDrawListener,
) -> Bool {
  let value = m_view_tree_observer_on_pre_draw_listener__on_pre_draw.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeObserver_OnPreDrawListener::cast(
  obj : T,
) -> ViewTreeObserver_OnPreDrawListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewTreeObserver$OnPreDrawListener.onPreDraw`.
pub fn ViewTreeObserver_OnPreDrawListener::implement(
  on_pre_draw : () -> Bool raise?,
) -> ViewTreeObserver_OnPreDrawListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewTreeObserver$OnPreDrawListener"],
    (__sig, _args) => {
      if __sig == "onPreDraw()Z" {
        Some(@JniRuntime.box_bool(on_pre_draw()))
      } else {
        None
      }
    },
  )
  ViewTreeObserver_OnPreDrawListener::from_jobject(__proxy)
}

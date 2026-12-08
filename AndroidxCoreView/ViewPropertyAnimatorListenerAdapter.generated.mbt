///|
/// This adapter class provides empty implementations of the methods from `ViewPropertyAnimatorListener`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorListenerAdapter>
/// java: androidx.core.view.ViewPropertyAnimatorListenerAdapter
pub struct ViewPropertyAnimatorListenerAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorListenerAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorListenerAdapter with fn from_jobject(
  obj,
) {
  ViewPropertyAnimatorListenerAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorListenerAdapter with fn static_class_name() {
  Some(b"androidx/core/view/ViewPropertyAnimatorListenerAdapter")
}

///|
pub impl Eq for ViewPropertyAnimatorListenerAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPropertyAnimatorListenerAdapter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPropertyAnimatorListenerAdapter with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPropertyAnimatorListenerAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPropertyAnimatorListenerAdapter with Eq::{equal, not_equal}

///|
pub extend ViewPropertyAnimatorListenerAdapter with Hash::{hash_combine, hash}

///|
pub extend ViewPropertyAnimatorListenerAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPropertyAnimatorListenerAdapter with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewPropertyAnimatorListenerAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPropertyAnimatorListenerAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPropertyAnimatorListenerAdapter {
  fn as_view_property_animator_listener_adapter(Self) -> ViewPropertyAnimatorListenerAdapter
}

///|
pub impl IsViewPropertyAnimatorListenerAdapter for ViewPropertyAnimatorListenerAdapter with fn as_view_property_animator_listener_adapter(
  self,
) {
  self
}

///|
pub extend ViewPropertyAnimatorListenerAdapter with IsViewPropertyAnimatorListenerAdapter::{
  as_view_property_animator_listener_adapter,
}

///|
pub impl IsViewPropertyAnimatorListener for ViewPropertyAnimatorListenerAdapter with fn as_view_property_animator_listener(
  self,
) {
  ViewPropertyAnimatorListener::from_jobject(self.0)
}

///|
pub extend ViewPropertyAnimatorListenerAdapter with IsViewPropertyAnimatorListener::{
  as_view_property_animator_listener,
}

///|
pub impl @JavaLang.IsObject for ViewPropertyAnimatorListenerAdapter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewPropertyAnimatorListenerAdapter with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_property_animator_listener_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorListenerAdapter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorListenerAdapter#ViewPropertyAnimatorListenerAdapter()>
pub fn ViewPropertyAnimatorListenerAdapter::new() -> ViewPropertyAnimatorListenerAdapter {
  let made = m_view_property_animator_listener_adapter__new.invoke_new_0()
  match made {
    Some(obj) => ViewPropertyAnimatorListenerAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorListenerAdapter::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_view_property_animator_listener_adapter__on_animation_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorListenerAdapter", b"onAnimationCancel",
  b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorListenerAdapter#onAnimationCancel(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewPropertyAnimatorListenerAdapter::on_animation_cancel(
  self : ViewPropertyAnimatorListenerAdapter,
  view : T,
) -> Unit {
  m_view_property_animator_listener_adapter__on_animation_cancel.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_view_property_animator_listener_adapter__on_animation_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorListenerAdapter", b"onAnimationEnd", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorListenerAdapter#onAnimationEnd(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewPropertyAnimatorListenerAdapter::on_animation_end(
  self : ViewPropertyAnimatorListenerAdapter,
  view : T,
) -> Unit {
  m_view_property_animator_listener_adapter__on_animation_end.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_view_property_animator_listener_adapter__on_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorListenerAdapter", b"onAnimationStart",
  b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorListenerAdapter#onAnimationStart(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewPropertyAnimatorListenerAdapter::on_animation_start(
  self : ViewPropertyAnimatorListenerAdapter,
  view : T,
) -> Unit {
  m_view_property_animator_listener_adapter__on_animation_start.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewPropertyAnimatorListenerAdapter::cast(
  obj : T,
) -> ViewPropertyAnimatorListenerAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

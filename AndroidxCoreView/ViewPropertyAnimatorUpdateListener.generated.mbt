///|
/// Implementors of this interface can add themselves as update listeners to an ViewPropertyAnimatorCompat instance to receive callbacks on every animation frame, after the current frame's
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorUpdateListener>
/// java: androidx.core.view.ViewPropertyAnimatorUpdateListener
pub struct ViewPropertyAnimatorUpdateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorUpdateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorUpdateListener with fn from_jobject(
  obj,
) {
  ViewPropertyAnimatorUpdateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorUpdateListener with fn static_class_name() {
  Some(b"androidx/core/view/ViewPropertyAnimatorUpdateListener")
}

///|
pub impl Eq for ViewPropertyAnimatorUpdateListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPropertyAnimatorUpdateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPropertyAnimatorUpdateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPropertyAnimatorUpdateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPropertyAnimatorUpdateListener with Eq::{equal, not_equal}

///|
pub extend ViewPropertyAnimatorUpdateListener with Hash::{hash_combine, hash}

///|
pub extend ViewPropertyAnimatorUpdateListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPropertyAnimatorUpdateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewPropertyAnimatorUpdateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPropertyAnimatorUpdateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPropertyAnimatorUpdateListener {
  fn as_view_property_animator_update_listener(Self) -> ViewPropertyAnimatorUpdateListener
}

///|
pub impl IsViewPropertyAnimatorUpdateListener for ViewPropertyAnimatorUpdateListener with fn as_view_property_animator_update_listener(
  self,
) {
  self
}

///|
pub extend ViewPropertyAnimatorUpdateListener with IsViewPropertyAnimatorUpdateListener::{
  as_view_property_animator_update_listener,
}

///|
pub impl @JavaLang.IsObject for ViewPropertyAnimatorUpdateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewPropertyAnimatorUpdateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_property_animator_update_listener__on_animation_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorUpdateListener", b"onAnimationUpdate",
  b"(Landroid/view/View;)V", false,
)

///|
/// Notifies the occurrence of another frame of the animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorUpdateListener#onAnimationUpdate(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewPropertyAnimatorUpdateListener::on_animation_update(
  self : ViewPropertyAnimatorUpdateListener,
  view : T,
) -> Unit {
  m_view_property_animator_update_listener__on_animation_update.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewPropertyAnimatorUpdateListener::cast(
  obj : T,
) -> ViewPropertyAnimatorUpdateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ViewPropertyAnimatorUpdateListener.onAnimationUpdate`.
pub fn ViewPropertyAnimatorUpdateListener::implement(
  on_animation_update : (@AndroidView.View) -> Unit raise?,
) -> ViewPropertyAnimatorUpdateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ViewPropertyAnimatorUpdateListener"],
    (__sig, __args) => {
      if __sig == "onAnimationUpdate(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidView.View = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidView.View::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidView.View::from_jobject(obj)
        }
        on_animation_update(__a0)
        None
      } else {
        None
      }
    },
  )
  ViewPropertyAnimatorUpdateListener::from_jobject(__proxy)
}

///|
/// An animation listener receives notifications from an animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorListener>
/// java: androidx.core.view.ViewPropertyAnimatorListener
pub struct ViewPropertyAnimatorListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorListener with fn from_jobject(
  obj,
) {
  ViewPropertyAnimatorListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorListener with fn static_class_name() {
  Some(b"androidx/core/view/ViewPropertyAnimatorListener")
}

///|
pub impl Eq for ViewPropertyAnimatorListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPropertyAnimatorListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPropertyAnimatorListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPropertyAnimatorListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPropertyAnimatorListener with Eq::{equal, not_equal}

///|
pub extend ViewPropertyAnimatorListener with Hash::{hash_combine, hash}

///|
pub extend ViewPropertyAnimatorListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPropertyAnimatorListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewPropertyAnimatorListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPropertyAnimatorListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPropertyAnimatorListener {
  fn as_view_property_animator_listener(Self) -> ViewPropertyAnimatorListener
}

///|
pub impl IsViewPropertyAnimatorListener for ViewPropertyAnimatorListener with fn as_view_property_animator_listener(
  self,
) {
  self
}

///|
pub extend ViewPropertyAnimatorListener with IsViewPropertyAnimatorListener::{
  as_view_property_animator_listener,
}

///|
pub impl @JavaLang.IsObject for ViewPropertyAnimatorListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewPropertyAnimatorListener with @JavaLang.IsObject::{as_object}

///|
let m_view_property_animator_listener__on_animation_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorListener", b"onAnimationCancel", b"(Landroid/view/View;)V",
  false,
)

///|
/// Notifies the cancellation of the animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorListener#onAnimationCancel(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewPropertyAnimatorListener::on_animation_cancel(
  self : ViewPropertyAnimatorListener,
  view : T,
) -> Unit {
  m_view_property_animator_listener__on_animation_cancel.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_view_property_animator_listener__on_animation_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorListener", b"onAnimationEnd", b"(Landroid/view/View;)V",
  false,
)

///|
/// Notifies the end of the animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorListener#onAnimationEnd(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewPropertyAnimatorListener::on_animation_end(
  self : ViewPropertyAnimatorListener,
  view : T,
) -> Unit {
  m_view_property_animator_listener__on_animation_end.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_view_property_animator_listener__on_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorListener", b"onAnimationStart", b"(Landroid/view/View;)V",
  false,
)

///|
/// Notifies the start of the animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorListener#onAnimationStart(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewPropertyAnimatorListener::on_animation_start(
  self : ViewPropertyAnimatorListener,
  view : T,
) -> Unit {
  m_view_property_animator_listener__on_animation_start.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewPropertyAnimatorListener::cast(
  obj : T,
) -> ViewPropertyAnimatorListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ViewPropertyAnimatorListener`.
pub fn ViewPropertyAnimatorListener::implement(
  on_animation_start? : (@AndroidView.View) -> Unit raise?,
  on_animation_end? : (@AndroidView.View) -> Unit raise?,
  on_animation_cancel? : (@AndroidView.View) -> Unit raise?,
) -> ViewPropertyAnimatorListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ViewPropertyAnimatorListener"],
    (__sig, __args) => {
      if __sig == "onAnimationStart(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        match on_animation_start {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onAnimationEnd(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        match on_animation_end {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onAnimationCancel(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        match on_animation_cancel {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  ViewPropertyAnimatorListener::from_jobject(__proxy)
}

///|
/// Listener that encapsulates a request to `WindowInsetsControllerCompat#controlWindowInsetsAnimation`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControlListenerCompat>
/// java: androidx.core.view.WindowInsetsAnimationControlListenerCompat
pub struct WindowInsetsAnimationControlListenerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControlListenerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControlListenerCompat with fn from_jobject(
  obj,
) {
  WindowInsetsAnimationControlListenerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControlListenerCompat with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsAnimationControlListenerCompat")
}

///|
pub impl Eq for WindowInsetsAnimationControlListenerCompat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsAnimationControlListenerCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsAnimationControlListenerCompat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsAnimationControlListenerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsAnimationControlListenerCompat with Eq::{
  equal,
  not_equal,
}

///|
pub extend WindowInsetsAnimationControlListenerCompat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WindowInsetsAnimationControlListenerCompat with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WindowInsetsAnimationControlListenerCompat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowInsetsAnimationControlListenerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsAnimationControlListenerCompat with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWindowInsetsAnimationControlListenerCompat {
  fn as_window_insets_animation_control_listener_compat(Self) -> WindowInsetsAnimationControlListenerCompat
}

///|
pub impl IsWindowInsetsAnimationControlListenerCompat for WindowInsetsAnimationControlListenerCompat with fn as_window_insets_animation_control_listener_compat(
  self,
) {
  self
}

///|
pub extend WindowInsetsAnimationControlListenerCompat with IsWindowInsetsAnimationControlListenerCompat::{
  as_window_insets_animation_control_listener_compat,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsAnimationControlListenerCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimationControlListenerCompat with @JavaLang.IsObject::{
  as_object,
}

///|
let m_window_insets_animation_control_listener_compat__on_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControlListenerCompat", b"onCancelled",
  b"(Landroidx/core/view/WindowInsetsAnimationControllerCompat;)V", false,
)

///|
/// Called when the request for control over the insets has been cancelled, either because the `android.os.CancellationSignal` associated with the `WindowInsetsControllerCompat#controlWindowInsetsAnimation request`
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControlListenerCompat#onCancelled(androidx.core.view.WindowInsetsAnimationControllerCompat)>
pub fn[T : IsWindowInsetsAnimationControllerCompat] WindowInsetsAnimationControlListenerCompat::on_cancelled(
  self : WindowInsetsAnimationControlListenerCompat,
  controller : T?,
) -> Unit {
  let held0 = match controller {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_window_insets_animation_controller_compat().as_jobject()
  }
  m_window_insets_animation_control_listener_compat__on_cancelled.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_window_insets_animation_control_listener_compat__on_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControlListenerCompat", b"onFinished",
  b"(Landroidx/core/view/WindowInsetsAnimationControllerCompat;)V", false,
)

///|
/// Called when the request for control over the insets has `WindowInsetsAnimationControllerCompat#finish finished`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControlListenerCompat#onFinished(androidx.core.view.WindowInsetsAnimationControllerCompat)>
pub fn[T : IsWindowInsetsAnimationControllerCompat] WindowInsetsAnimationControlListenerCompat::on_finished(
  self : WindowInsetsAnimationControlListenerCompat,
  controller : T,
) -> Unit {
  m_window_insets_animation_control_listener_compat__on_finished.invoke_void_obj(
    self.0,
    controller.as_window_insets_animation_controller_compat().as_jobject(),
  )
}

///|
let m_window_insets_animation_control_listener_compat__on_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControlListenerCompat", b"onReady", b"(Landroidx/core/view/WindowInsetsAnimationControllerCompat;I)V",
  false,
)

///|
/// Called when the animation is ready to be controlled.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControlListenerCompat#onReady(androidx.core.view.WindowInsetsAnimationControllerCompat,%20int)>
pub fn[T : IsWindowInsetsAnimationControllerCompat] WindowInsetsAnimationControlListenerCompat::on_ready(
  self : WindowInsetsAnimationControlListenerCompat,
  controller : T,
  types : Int32,
) -> Unit {
  m_window_insets_animation_control_listener_compat__on_ready.invoke_void_obj_i32(
    self.0,
    controller.as_window_insets_animation_controller_compat().as_jobject(),
    types,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimationControlListenerCompat::cast(
  obj : T,
) -> WindowInsetsAnimationControlListenerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.WindowInsetsAnimationControlListenerCompat`.
pub fn WindowInsetsAnimationControlListenerCompat::implement(
  on_ready? : (WindowInsetsAnimationControllerCompat, Int32) -> Unit raise?,
  on_finished? : (WindowInsetsAnimationControllerCompat) -> Unit raise?,
  on_cancelled? : (WindowInsetsAnimationControllerCompat?) -> Unit raise?,
) -> WindowInsetsAnimationControlListenerCompat raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/WindowInsetsAnimationControlListenerCompat"],
    (__sig, __args) => {
      if __sig ==
        "onReady(Landroidx/core/view/WindowInsetsAnimationControllerCompat;I)V" &&
        __args.length() >= 2 {
        match on_ready {
          None => None
          Some(__cb) => {
            let __a0 : WindowInsetsAnimationControllerCompat = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                WindowInsetsAnimationControllerCompat::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) =>
                WindowInsetsAnimationControllerCompat::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onFinished(Landroidx/core/view/WindowInsetsAnimationControllerCompat;)V" &&
        __args.length() >= 1 {
        match on_finished {
          None => None
          Some(__cb) => {
            let __a0 : WindowInsetsAnimationControllerCompat = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                WindowInsetsAnimationControllerCompat::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) =>
                WindowInsetsAnimationControllerCompat::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onCancelled(Landroidx/core/view/WindowInsetsAnimationControllerCompat;)V" &&
        __args.length() >= 1 {
        match on_cancelled {
          None => None
          Some(__cb) => {
            let __a0 : WindowInsetsAnimationControllerCompat? = match
              __args[0] {
              None => None
              Some(obj) =>
                Some(WindowInsetsAnimationControllerCompat::from_jobject(obj))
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
  WindowInsetsAnimationControlListenerCompat::from_jobject(__proxy)
}

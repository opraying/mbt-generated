///|
/// Listener that encapsulates a request to `WindowInsetsController#controlWindowInsetsAnimation`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationControlListener>
/// java: android.view.WindowInsetsAnimationControlListener
pub struct WindowInsetsAnimationControlListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControlListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControlListener with fn from_jobject(
  obj,
) {
  WindowInsetsAnimationControlListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControlListener with fn static_class_name() {
  Some(b"android/view/WindowInsetsAnimationControlListener")
}

///|
pub impl Eq for WindowInsetsAnimationControlListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsAnimationControlListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsAnimationControlListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsAnimationControlListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsAnimationControlListener with Eq::{equal, not_equal}

///|
pub extend WindowInsetsAnimationControlListener with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsAnimationControlListener with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsAnimationControlListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowInsetsAnimationControlListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsAnimationControlListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsAnimationControlListener {
  fn as_window_insets_animation_control_listener(Self) -> WindowInsetsAnimationControlListener
}

///|
pub impl IsWindowInsetsAnimationControlListener for WindowInsetsAnimationControlListener with fn as_window_insets_animation_control_listener(
  self,
) {
  self
}

///|
pub extend WindowInsetsAnimationControlListener with IsWindowInsetsAnimationControlListener::{
  as_window_insets_animation_control_listener,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsAnimationControlListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimationControlListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_window_insets_animation_control_listener__on_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationControlListener", b"onCancelled", b"(Landroid/view/WindowInsetsAnimationController;)V",
  false,
)

///|
/// Called when the request for control over the insets has been cancelled, either because the `android.os.CancellationSignal` associated with the `WindowInsetsController#controlWindowInsetsAnimation request`
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationControlListener#onCancelled(android.view.WindowInsetsAnimationController)>
pub fn[T : IsWindowInsetsAnimationController] WindowInsetsAnimationControlListener::on_cancelled(
  self : WindowInsetsAnimationControlListener,
  controller : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match controller {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_window_insets_animation_controller().as_jobject()
  }
  m_window_insets_animation_control_listener__on_cancelled.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn WindowInsetsAnimationControlListener::on_cancelled_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_control_listener__on_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationControlListener", b"onFinished", b"(Landroid/view/WindowInsetsAnimationController;)V",
  false,
)

///|
/// Called when the request for control over the insets has `WindowInsetsAnimationController#finish finished`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationControlListener#onFinished(android.view.WindowInsetsAnimationController)>
pub fn[T : IsWindowInsetsAnimationController] WindowInsetsAnimationControlListener::on_finished(
  self : WindowInsetsAnimationControlListener,
  controller : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_animation_control_listener__on_finished.invoke_void_obj(
    self.0,
    controller.as_window_insets_animation_controller().as_jobject(),
  )
}

///|
pub fn WindowInsetsAnimationControlListener::on_finished_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_control_listener__on_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationControlListener", b"onReady", b"(Landroid/view/WindowInsetsAnimationController;I)V",
  false,
)

///|
/// Called when the animation is ready to be controlled.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationControlListener#onReady(android.view.WindowInsetsAnimationController,%20int)>
pub fn[T : IsWindowInsetsAnimationController] WindowInsetsAnimationControlListener::on_ready(
  self : WindowInsetsAnimationControlListener,
  controller : T,
  types : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_animation_control_listener__on_ready.invoke_void_obj_i32(
    self.0,
    controller.as_window_insets_animation_controller().as_jobject(),
    types,
  )
}

///|
pub fn WindowInsetsAnimationControlListener::on_ready_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimationControlListener::cast(
  obj : T,
) -> WindowInsetsAnimationControlListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.WindowInsetsAnimationControlListener`.
pub fn WindowInsetsAnimationControlListener::implement(
  on_ready? : (WindowInsetsAnimationController, Int32) -> Unit raise?,
  on_finished? : (WindowInsetsAnimationController) -> Unit raise?,
  on_cancelled? : (WindowInsetsAnimationController?) -> Unit raise?,
) -> WindowInsetsAnimationControlListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/WindowInsetsAnimationControlListener"],
    (__sig, __args) => {
      if __sig == "onReady(Landroid/view/WindowInsetsAnimationController;I)V" &&
        __args.length() >= 2 {
        match on_ready {
          None => None
          Some(__cb) => {
            let __a0 : WindowInsetsAnimationController = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                WindowInsetsAnimationController::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => WindowInsetsAnimationController::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onFinished(Landroid/view/WindowInsetsAnimationController;)V" &&
        __args.length() >= 1 {
        match on_finished {
          None => None
          Some(__cb) => {
            let __a0 : WindowInsetsAnimationController = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                WindowInsetsAnimationController::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => WindowInsetsAnimationController::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onCancelled(Landroid/view/WindowInsetsAnimationController;)V" &&
        __args.length() >= 1 {
        match on_cancelled {
          None => None
          Some(__cb) => {
            let __a0 : WindowInsetsAnimationController? = match __args[0] {
              None => None
              Some(obj) =>
                Some(WindowInsetsAnimationController::from_jobject(obj))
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
  WindowInsetsAnimationControlListener::from_jobject(__proxy)
}

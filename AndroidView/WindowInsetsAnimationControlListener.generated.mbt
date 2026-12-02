/// Listener that encapsulates a request to `WindowInsetsController#controlWindowInsetsAnimation`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationControlListener>
/// java: android.view.WindowInsetsAnimationControlListener
pub struct WindowInsetsAnimationControlListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControlListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControlListener with from_jobject(obj) {
  WindowInsetsAnimationControlListener(obj)
}

pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControlListener with static_class_name() {
  Some(b"android/view/WindowInsetsAnimationControlListener")
}

pub impl Eq for WindowInsetsAnimationControlListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WindowInsetsAnimationControlListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WindowInsetsAnimationControlListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WindowInsetsAnimationControlListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WindowInsetsAnimationControlListener with Eq::{equal, not_equal}

pub extend WindowInsetsAnimationControlListener with Hash::{hash_combine, hash}

pub extend WindowInsetsAnimationControlListener with Show::{output, to_string}

pub impl @debug.Debug for WindowInsetsAnimationControlListener with to_repr(self) {
  @debug.Repr::opaque_("WindowInsetsAnimationControlListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend WindowInsetsAnimationControlListener with @debug.Debug::{to_repr}

pub(open) trait IsWindowInsetsAnimationControlListener {
  as_window_insets_animation_control_listener(Self) -> WindowInsetsAnimationControlListener
}

pub impl IsWindowInsetsAnimationControlListener for WindowInsetsAnimationControlListener with as_window_insets_animation_control_listener(self) {
  self
}

pub extend WindowInsetsAnimationControlListener with IsWindowInsetsAnimationControlListener::{as_window_insets_animation_control_listener}

pub impl @JavaLang.IsObject for WindowInsetsAnimationControlListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WindowInsetsAnimationControlListener with @JavaLang.IsObject::{as_object}

let m_window_insets_animation_control_listener__on_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsetsAnimationControlListener", b"onCancelled", b"(Landroid/view/WindowInsetsAnimationController;)V", false)
/// Called when the request for control over the insets has been cancelled, either because the `android.os.CancellationSignal` associated with the `WindowInsetsController#controlWindowInsetsAnimation request`
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationControlListener#onCancelled(android.view.WindowInsetsAnimationController)>
pub fn[T : IsWindowInsetsAnimationController] WindowInsetsAnimationControlListener::on_cancelled(self : WindowInsetsAnimationControlListener, controller : T?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match controller {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_window_insets_animation_controller().as_jobject()
  }
  m_window_insets_animation_control_listener__on_cancelled.invoke_void_obj(self.0, held0)
}
pub fn WindowInsetsAnimationControlListener::on_cancelled_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_window_insets_animation_control_listener__on_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsetsAnimationControlListener", b"onFinished", b"(Landroid/view/WindowInsetsAnimationController;)V", false)
/// Called when the request for control over the insets has `WindowInsetsAnimationController#finish finished`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationControlListener#onFinished(android.view.WindowInsetsAnimationController)>
pub fn[T : IsWindowInsetsAnimationController] WindowInsetsAnimationControlListener::on_finished(self : WindowInsetsAnimationControlListener, controller : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_animation_control_listener__on_finished.invoke_void_obj(self.0, controller.as_window_insets_animation_controller().as_jobject())
}
pub fn WindowInsetsAnimationControlListener::on_finished_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_window_insets_animation_control_listener__on_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsetsAnimationControlListener", b"onReady", b"(Landroid/view/WindowInsetsAnimationController;I)V", false)
/// Called when the animation is ready to be controlled.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationControlListener#onReady(android.view.WindowInsetsAnimationController,%20int)>
pub fn[T : IsWindowInsetsAnimationController] WindowInsetsAnimationControlListener::on_ready(self : WindowInsetsAnimationControlListener, controller : T, types : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_insets_animation_control_listener__on_ready.borrow_args(2)
  let held0 = controller.as_window_insets_animation_controller().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, types)
  m_window_insets_animation_control_listener__on_ready.invoke_void(self.0, args)
  m_window_insets_animation_control_listener__on_ready.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn WindowInsetsAnimationControlListener::on_ready_available() -> Bool {
  @JniRuntime.api_available(30)
}

pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimationControlListener::cast(obj : T) -> WindowInsetsAnimationControlListener? {
  @JniRuntime.cast(obj.as_jobject())
}


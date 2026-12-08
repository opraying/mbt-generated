///|
/// Coordinates the timing of animations, input and drawing.
/// Docs: <https://developer.android.com/reference/android/view/Choreographer>
/// java: android.view.Choreographer
pub struct Choreographer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Choreographer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Choreographer with fn from_jobject(obj) {
  Choreographer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Choreographer with fn static_class_name() {
  Some(b"android/view/Choreographer")
}

///|
pub impl Eq for Choreographer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Choreographer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Choreographer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Choreographer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Choreographer with Eq::{equal, not_equal}

///|
pub extend Choreographer with Hash::{hash_combine, hash}

///|
pub extend Choreographer with Show::{output, to_string}

///|
pub impl @debug.Debug for Choreographer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Choreographer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Choreographer with @debug.Debug::{to_repr}

///|
pub(open) trait IsChoreographer {
  fn as_choreographer(Self) -> Choreographer
}

///|
pub impl IsChoreographer for Choreographer with fn as_choreographer(self) {
  self
}

///|
pub extend Choreographer with IsChoreographer::{as_choreographer}

///|
pub impl @JavaLang.IsObject for Choreographer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Choreographer with @JavaLang.IsObject::{as_object}

///|
let m_choreographer__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer", b"getInstance", b"()Landroid/view/Choreographer;",
  true,
)

///|
/// Gets the choreographer for the calling thread.
/// Docs: <https://developer.android.com/reference/android/view/Choreographer#getInstance()>
pub fn Choreographer::instance() -> Choreographer? {
  let value = m_choreographer__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Choreographer::from_jobject(obj))
  }
}

///|
let m_choreographer__post_frame_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer", b"postFrameCallback", b"(Landroid/view/Choreographer$FrameCallback;)V",
  false,
)

///|
/// Posts a frame callback to run on the next frame.
/// Docs: <https://developer.android.com/reference/android/view/Choreographer#postFrameCallback(android.view.Choreographer.FrameCallback)>
pub fn[T : IsChoreographer_FrameCallback] Choreographer::post_frame_callback(
  self : Choreographer,
  callback : T,
) -> Unit {
  m_choreographer__post_frame_callback.invoke_void_obj(
    self.0,
    callback.as_choreographer_frame_callback().as_jobject(),
  )
}

///|
let m_choreographer__post_frame_callback_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer", b"postFrameCallbackDelayed", b"(Landroid/view/Choreographer$FrameCallback;J)V",
  false,
)

///|
/// Posts a frame callback to run on the next frame after the specified delay.
/// Docs: <https://developer.android.com/reference/android/view/Choreographer#postFrameCallbackDelayed(android.view.Choreographer.FrameCallback,%20long)>
pub fn[T : IsChoreographer_FrameCallback] Choreographer::post_frame_callback_delayed(
  self : Choreographer,
  callback : T,
  delay_millis : Int64,
) -> Unit {
  let args = m_choreographer__post_frame_callback_delayed.borrow_args(2)
  let held0 = callback.as_choreographer_frame_callback().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay_millis)
  m_choreographer__post_frame_callback_delayed.invoke_void(self.0, args)
  m_choreographer__post_frame_callback_delayed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_choreographer__post_vsync_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer", b"postVsyncCallback", b"(Landroid/view/Choreographer$VsyncCallback;)V",
  false,
)

///|
/// Posts a vsync callback to run on the next frame.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer#postVsyncCallback(android.view.Choreographer.VsyncCallback)>
pub fn[T : IsChoreographer_VsyncCallback] Choreographer::post_vsync_callback(
  self : Choreographer,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_choreographer__post_vsync_callback.invoke_void_obj(
    self.0,
    callback.as_choreographer_vsync_callback().as_jobject(),
  )
}

///|
pub fn Choreographer::post_vsync_callback_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_choreographer__remove_frame_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer", b"removeFrameCallback", b"(Landroid/view/Choreographer$FrameCallback;)V",
  false,
)

///|
/// Removes a previously posted frame callback.
/// Docs: <https://developer.android.com/reference/android/view/Choreographer#removeFrameCallback(android.view.Choreographer.FrameCallback)>
pub fn[T : IsChoreographer_FrameCallback] Choreographer::remove_frame_callback(
  self : Choreographer,
  callback : T,
) -> Unit {
  m_choreographer__remove_frame_callback.invoke_void_obj(
    self.0,
    callback.as_choreographer_frame_callback().as_jobject(),
  )
}

///|
let m_choreographer__remove_vsync_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer", b"removeVsyncCallback", b"(Landroid/view/Choreographer$VsyncCallback;)V",
  false,
)

///|
/// Removes a previously posted vsync callback.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer#removeVsyncCallback(android.view.Choreographer.VsyncCallback)>
pub fn[T : IsChoreographer_VsyncCallback] Choreographer::remove_vsync_callback(
  self : Choreographer,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_choreographer_vsync_callback().as_jobject()
  }
  m_choreographer__remove_vsync_callback.invoke_void_obj(self.0, held0)
}

///|
pub fn Choreographer::remove_vsync_callback_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Choreographer::cast(
  obj : T,
) -> Choreographer? {
  @JniRuntime.cast(obj.as_jobject())
}

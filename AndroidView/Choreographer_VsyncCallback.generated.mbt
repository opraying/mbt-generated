///|
/// Implement this interface to receive a callback to start the next frame.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.VsyncCallback>
/// java: android.view.Choreographer$VsyncCallback
pub struct Choreographer_VsyncCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Choreographer_VsyncCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Choreographer_VsyncCallback with fn from_jobject(
  obj,
) {
  Choreographer_VsyncCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for Choreographer_VsyncCallback with fn static_class_name() {
  Some(b"android/view/Choreographer$VsyncCallback")
}

///|
pub impl Eq for Choreographer_VsyncCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Choreographer_VsyncCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Choreographer_VsyncCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Choreographer_VsyncCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Choreographer_VsyncCallback with Eq::{equal, not_equal}

///|
pub extend Choreographer_VsyncCallback with Hash::{hash_combine, hash}

///|
pub extend Choreographer_VsyncCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for Choreographer_VsyncCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Choreographer_VsyncCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Choreographer_VsyncCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsChoreographer_VsyncCallback {
  fn as_choreographer_vsync_callback(Self) -> Choreographer_VsyncCallback
}

///|
pub impl IsChoreographer_VsyncCallback for Choreographer_VsyncCallback with fn as_choreographer_vsync_callback(
  self,
) {
  self
}

///|
pub extend Choreographer_VsyncCallback with IsChoreographer_VsyncCallback::{
  as_choreographer_vsync_callback,
}

///|
pub impl @JavaLang.IsObject for Choreographer_VsyncCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Choreographer_VsyncCallback with @JavaLang.IsObject::{as_object}

///|
let m_choreographer_vsync_callback__on_vsync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer$VsyncCallback", b"onVsync", b"(Landroid/view/Choreographer$FrameData;)V",
  false,
)

///|
/// Called when a new display frame is being rendered.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.VsyncCallback#onVsync(android.view.Choreographer.FrameData)>
pub fn[T : IsChoreographer_FrameData] Choreographer_VsyncCallback::on_vsync(
  self : Choreographer_VsyncCallback,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_choreographer_vsync_callback__on_vsync.invoke_void_obj(
    self.0,
    data.as_choreographer_frame_data().as_jobject(),
  )
}

///|
pub fn Choreographer_VsyncCallback::on_vsync_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Choreographer_VsyncCallback::cast(
  obj : T,
) -> Choreographer_VsyncCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.Choreographer$VsyncCallback.onVsync`.
pub fn Choreographer_VsyncCallback::implement(
  on_vsync : (Choreographer_FrameData) -> Unit raise?,
) -> Choreographer_VsyncCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/Choreographer$VsyncCallback"],
    (__sig, __args) => {
      if __sig == "onVsync(Landroid/view/Choreographer$FrameData;)V" &&
        __args.length() >= 1 {
        let __a0 : Choreographer_FrameData = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            Choreographer_FrameData::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Choreographer_FrameData::from_jobject(obj)
        }
        on_vsync(__a0)
        None
      } else {
        None
      }
    },
  )
  Choreographer_VsyncCallback::from_jobject(__proxy)
}

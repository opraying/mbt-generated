///|
/// Implement this interface to receive a callback when a new display frame is being rendered.
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.FrameCallback>
/// java: android.view.Choreographer$FrameCallback
pub struct Choreographer_FrameCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Choreographer_FrameCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Choreographer_FrameCallback with fn from_jobject(
  obj,
) {
  Choreographer_FrameCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for Choreographer_FrameCallback with fn static_class_name() {
  Some(b"android/view/Choreographer$FrameCallback")
}

///|
pub impl Eq for Choreographer_FrameCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Choreographer_FrameCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Choreographer_FrameCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Choreographer_FrameCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Choreographer_FrameCallback with Eq::{equal, not_equal}

///|
pub extend Choreographer_FrameCallback with Hash::{hash_combine, hash}

///|
pub extend Choreographer_FrameCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for Choreographer_FrameCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Choreographer_FrameCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Choreographer_FrameCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsChoreographer_FrameCallback {
  fn as_choreographer_frame_callback(Self) -> Choreographer_FrameCallback
}

///|
pub impl IsChoreographer_FrameCallback for Choreographer_FrameCallback with fn as_choreographer_frame_callback(
  self,
) {
  self
}

///|
pub extend Choreographer_FrameCallback with IsChoreographer_FrameCallback::{
  as_choreographer_frame_callback,
}

///|
pub impl @JavaLang.IsObject for Choreographer_FrameCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Choreographer_FrameCallback with @JavaLang.IsObject::{as_object}

///|
let m_choreographer_frame_callback__do_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer$FrameCallback", b"doFrame", b"(J)V", false,
)

///|
/// Called when a new display frame is being rendered.
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.FrameCallback#doFrame(long)>
pub fn Choreographer_FrameCallback::do_frame(
  self : Choreographer_FrameCallback,
  frame_time_nanos : Int64,
) -> Unit {
  m_choreographer_frame_callback__do_frame.invoke_void_i64(
    self.0,
    frame_time_nanos,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Choreographer_FrameCallback::cast(
  obj : T,
) -> Choreographer_FrameCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.Choreographer$FrameCallback.doFrame`.
pub fn Choreographer_FrameCallback::implement(
  do_frame : (Int64) -> Unit raise?,
) -> Choreographer_FrameCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/Choreographer$FrameCallback"],
    (__sig, __args) => {
      if __sig == "doFrame(J)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_long(__args[0])
        do_frame(__a0)
        None
      } else {
        None
      }
    },
  )
  Choreographer_FrameCallback::from_jobject(__proxy)
}

///|
/// Interface definition for a callback to be invoked when an error occurs while recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OnErrorListener>
/// java: android.media.MediaRecorder$OnErrorListener
pub struct MediaRecorder_OnErrorListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_OnErrorListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_OnErrorListener with fn from_jobject(
  obj,
) {
  MediaRecorder_OnErrorListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_OnErrorListener with fn static_class_name() {
  Some(b"android/media/MediaRecorder$OnErrorListener")
}

///|
pub impl Eq for MediaRecorder_OnErrorListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRecorder_OnErrorListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRecorder_OnErrorListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRecorder_OnErrorListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRecorder_OnErrorListener with Eq::{equal, not_equal}

///|
pub extend MediaRecorder_OnErrorListener with Hash::{hash_combine, hash}

///|
pub extend MediaRecorder_OnErrorListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRecorder_OnErrorListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRecorder_OnErrorListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRecorder_OnErrorListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRecorder_OnErrorListener {
  fn as_media_recorder_on_error_listener(Self) -> MediaRecorder_OnErrorListener
}

///|
pub impl IsMediaRecorder_OnErrorListener for MediaRecorder_OnErrorListener with fn as_media_recorder_on_error_listener(
  self,
) {
  self
}

///|
pub extend MediaRecorder_OnErrorListener with IsMediaRecorder_OnErrorListener::{
  as_media_recorder_on_error_listener,
}

///|
pub impl @JavaLang.IsObject for MediaRecorder_OnErrorListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRecorder_OnErrorListener with @JavaLang.IsObject::{as_object}

///|
let m_media_recorder_on_error_listener__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder$OnErrorListener", b"onError", b"(Landroid/media/MediaRecorder;II)V",
  false,
)

///|
/// Called when an error occurs while recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OnErrorListener#onError(android.media.MediaRecorder,%20int,%20int)>
pub fn[T : IsMediaRecorder] MediaRecorder_OnErrorListener::on_error(
  self : MediaRecorder_OnErrorListener,
  mr : T,
  what : Int32,
  extra : Int32,
) -> Unit {
  m_media_recorder_on_error_listener__on_error.invoke_void_obj_i32_i32(
    self.0,
    mr.as_media_recorder().as_jobject(),
    what,
    extra,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRecorder_OnErrorListener::cast(
  obj : T,
) -> MediaRecorder_OnErrorListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaRecorder$OnErrorListener.onError`.
pub fn MediaRecorder_OnErrorListener::implement(
  on_error : (MediaRecorder?, Int32, Int32) -> Unit raise?,
) -> MediaRecorder_OnErrorListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaRecorder$OnErrorListener"],
    (__sig, __args) => {
      if __sig == "onError(Landroid/media/MediaRecorder;II)V" &&
        __args.length() >= 3 {
        let __a0 : MediaRecorder? = match __args[0] {
          None => None
          Some(obj) => Some(MediaRecorder::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        on_error(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  MediaRecorder_OnErrorListener::from_jobject(__proxy)
}

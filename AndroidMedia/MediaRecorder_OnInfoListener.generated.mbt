///|
/// Interface definition of a callback to be invoked to communicate some info and/or warning about the recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OnInfoListener>
/// java: android.media.MediaRecorder$OnInfoListener
pub struct MediaRecorder_OnInfoListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_OnInfoListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_OnInfoListener with fn from_jobject(
  obj,
) {
  MediaRecorder_OnInfoListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder_OnInfoListener with fn static_class_name() {
  Some(b"android/media/MediaRecorder$OnInfoListener")
}

///|
pub impl Eq for MediaRecorder_OnInfoListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRecorder_OnInfoListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRecorder_OnInfoListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRecorder_OnInfoListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRecorder_OnInfoListener with Eq::{equal, not_equal}

///|
pub extend MediaRecorder_OnInfoListener with Hash::{hash_combine, hash}

///|
pub extend MediaRecorder_OnInfoListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRecorder_OnInfoListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRecorder_OnInfoListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRecorder_OnInfoListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRecorder_OnInfoListener {
  fn as_media_recorder_on_info_listener(Self) -> MediaRecorder_OnInfoListener
}

///|
pub impl IsMediaRecorder_OnInfoListener for MediaRecorder_OnInfoListener with fn as_media_recorder_on_info_listener(
  self,
) {
  self
}

///|
pub extend MediaRecorder_OnInfoListener with IsMediaRecorder_OnInfoListener::{
  as_media_recorder_on_info_listener,
}

///|
pub impl @JavaLang.IsObject for MediaRecorder_OnInfoListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRecorder_OnInfoListener with @JavaLang.IsObject::{as_object}

///|
let m_media_recorder_on_info_listener__on_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder$OnInfoListener", b"onInfo", b"(Landroid/media/MediaRecorder;II)V",
  false,
)

///|
/// Called to indicate an info or a warning during recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder.OnInfoListener#onInfo(android.media.MediaRecorder,%20int,%20int)>
pub fn[T : IsMediaRecorder] MediaRecorder_OnInfoListener::on_info(
  self : MediaRecorder_OnInfoListener,
  mr : T,
  what : Int32,
  extra : Int32,
) -> Unit {
  m_media_recorder_on_info_listener__on_info.invoke_void_obj_i32_i32(
    self.0,
    mr.as_media_recorder().as_jobject(),
    what,
    extra,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRecorder_OnInfoListener::cast(
  obj : T,
) -> MediaRecorder_OnInfoListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaRecorder$OnInfoListener.onInfo`.
pub fn MediaRecorder_OnInfoListener::implement(
  on_info : (MediaRecorder?, Int32, Int32) -> Unit raise?,
) -> MediaRecorder_OnInfoListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaRecorder$OnInfoListener"],
    (__sig, __args) => {
      if __sig == "onInfo(Landroid/media/MediaRecorder;II)V" &&
        __args.length() >= 3 {
        let __a0 : MediaRecorder? = match __args[0] {
          None => None
          Some(obj) => Some(MediaRecorder::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        on_info(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  MediaRecorder_OnInfoListener::from_jobject(__proxy)
}

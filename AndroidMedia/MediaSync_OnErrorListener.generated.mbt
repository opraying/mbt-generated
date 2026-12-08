///|
/// Interface definition of a callback to be invoked when there has been an error during an asynchronous operation (other errors will throw exceptions at method call time).
/// Docs: <https://developer.android.com/reference/android/media/MediaSync.OnErrorListener>
/// java: android.media.MediaSync$OnErrorListener
pub struct MediaSync_OnErrorListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSync_OnErrorListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSync_OnErrorListener with fn from_jobject(
  obj,
) {
  MediaSync_OnErrorListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSync_OnErrorListener with fn static_class_name() {
  Some(b"android/media/MediaSync$OnErrorListener")
}

///|
pub impl Eq for MediaSync_OnErrorListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSync_OnErrorListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSync_OnErrorListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSync_OnErrorListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSync_OnErrorListener with Eq::{equal, not_equal}

///|
pub extend MediaSync_OnErrorListener with Hash::{hash_combine, hash}

///|
pub extend MediaSync_OnErrorListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSync_OnErrorListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaSync_OnErrorListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSync_OnErrorListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSync_OnErrorListener {
  fn as_media_sync_on_error_listener(Self) -> MediaSync_OnErrorListener
}

///|
pub impl IsMediaSync_OnErrorListener for MediaSync_OnErrorListener with fn as_media_sync_on_error_listener(
  self,
) {
  self
}

///|
pub extend MediaSync_OnErrorListener with IsMediaSync_OnErrorListener::{
  as_media_sync_on_error_listener,
}

///|
pub impl @JavaLang.IsObject for MediaSync_OnErrorListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSync_OnErrorListener with @JavaLang.IsObject::{as_object}

///|
let m_media_sync_on_error_listener__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync$OnErrorListener", b"onError", b"(Landroid/media/MediaSync;II)V",
  false,
)

///|
/// Called to indicate an error.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync.OnErrorListener#onError(android.media.MediaSync,%20int,%20int)>
pub fn[T : IsMediaSync] MediaSync_OnErrorListener::on_error(
  self : MediaSync_OnErrorListener,
  sync : T,
  what : Int32,
  extra : Int32,
) -> Unit {
  m_media_sync_on_error_listener__on_error.invoke_void_obj_i32_i32(
    self.0,
    sync.as_media_sync().as_jobject(),
    what,
    extra,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSync_OnErrorListener::cast(
  obj : T,
) -> MediaSync_OnErrorListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaSync$OnErrorListener.onError`.
pub fn MediaSync_OnErrorListener::implement(
  on_error : (MediaSync, Int32, Int32) -> Unit raise?,
) -> MediaSync_OnErrorListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaSync$OnErrorListener"],
    (__sig, __args) => {
      if __sig == "onError(Landroid/media/MediaSync;II)V" &&
        __args.length() >= 3 {
        let __a0 : MediaSync = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MediaSync::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaSync::from_jobject(obj)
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
  MediaSync_OnErrorListener::from_jobject(__proxy)
}

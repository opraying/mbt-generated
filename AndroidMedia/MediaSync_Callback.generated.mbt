///|
/// MediaSync callback interface.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync.Callback>
/// java: android.media.MediaSync$Callback
pub struct MediaSync_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSync_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSync_Callback with fn from_jobject(obj) {
  MediaSync_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSync_Callback with fn static_class_name() {
  Some(b"android/media/MediaSync$Callback")
}

///|
pub impl Eq for MediaSync_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSync_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSync_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSync_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSync_Callback with Eq::{equal, not_equal}

///|
pub extend MediaSync_Callback with Hash::{hash_combine, hash}

///|
pub extend MediaSync_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSync_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaSync_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSync_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSync_Callback {
  fn as_media_sync_callback(Self) -> MediaSync_Callback
}

///|
pub impl IsMediaSync_Callback for MediaSync_Callback with fn as_media_sync_callback(
  self,
) {
  self
}

///|
pub extend MediaSync_Callback with IsMediaSync_Callback::{
  as_media_sync_callback,
}

///|
pub impl @JavaLang.IsObject for MediaSync_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSync_Callback with @JavaLang.IsObject::{as_object}

///|
let m_media_sync_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaSync.Callback#Callback()>
pub fn MediaSync_Callback::new() -> MediaSync_Callback {
  let made = m_media_sync_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaSync_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaSync_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_sync_callback__on_audio_buffer_consumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSync$Callback", b"onAudioBufferConsumed", b"(Landroid/media/MediaSync;Ljava/nio/ByteBuffer;I)V",
  false,
)

///|
/// Called when returning an audio buffer which has been consumed.
/// Docs: <https://developer.android.com/reference/android/media/MediaSync.Callback#onAudioBufferConsumed(android.media.MediaSync,%20java.nio.ByteBuffer,%20int)>
pub fn[T0 : IsMediaSync, T1 : @JavaNio.IsByteBuffer] MediaSync_Callback::on_audio_buffer_consumed(
  self : MediaSync_Callback,
  sync : T0,
  audio_buffer : T1,
  buffer_id : Int32,
) -> Unit {
  let args = m_media_sync_callback__on_audio_buffer_consumed.borrow_args(3)
  let held0 = sync.as_media_sync().as_jobject()
  args.set_obj(0, held0)
  let held1 = audio_buffer.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, buffer_id)
  m_media_sync_callback__on_audio_buffer_consumed.invoke_void(self.0, args)
  m_media_sync_callback__on_audio_buffer_consumed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSync_Callback::cast(
  obj : T,
) -> MediaSync_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

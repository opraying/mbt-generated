///|
/// Interface definition for a listener for codec format changes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.OnCodecFormatChangedListener>
/// java: android.media.AudioTrack$OnCodecFormatChangedListener
pub struct AudioTrack_OnCodecFormatChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioTrack_OnCodecFormatChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack_OnCodecFormatChangedListener with fn from_jobject(
  obj,
) {
  AudioTrack_OnCodecFormatChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack_OnCodecFormatChangedListener with fn static_class_name() {
  Some(b"android/media/AudioTrack$OnCodecFormatChangedListener")
}

///|
pub impl Eq for AudioTrack_OnCodecFormatChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AudioTrack_OnCodecFormatChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioTrack_OnCodecFormatChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioTrack_OnCodecFormatChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioTrack_OnCodecFormatChangedListener with Eq::{equal, not_equal}

///|
pub extend AudioTrack_OnCodecFormatChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AudioTrack_OnCodecFormatChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AudioTrack_OnCodecFormatChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioTrack_OnCodecFormatChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioTrack_OnCodecFormatChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioTrack_OnCodecFormatChangedListener {
  fn as_audio_track_on_codec_format_changed_listener(Self) -> AudioTrack_OnCodecFormatChangedListener
}

///|
pub impl IsAudioTrack_OnCodecFormatChangedListener for AudioTrack_OnCodecFormatChangedListener with fn as_audio_track_on_codec_format_changed_listener(
  self,
) {
  self
}

///|
pub extend AudioTrack_OnCodecFormatChangedListener with IsAudioTrack_OnCodecFormatChangedListener::{
  as_audio_track_on_codec_format_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AudioTrack_OnCodecFormatChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioTrack_OnCodecFormatChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_track_on_codec_format_changed_listener__on_codec_format_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$OnCodecFormatChangedListener", b"onCodecFormatChanged",
  b"(Landroid/media/AudioTrack;Landroid/media/AudioMetadataReadMap;)V", false,
)

///|
/// Called when the compressed codec format changes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.OnCodecFormatChangedListener#onCodecFormatChanged(android.media.AudioTrack,%20android.media.AudioMetadataReadMap)>
pub fn[T0 : IsAudioTrack, T1 : IsAudioMetadataReadMap] AudioTrack_OnCodecFormatChangedListener::on_codec_format_changed(
  self : AudioTrack_OnCodecFormatChangedListener,
  audio_track : T0,
  info : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held1 = match info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_audio_metadata_read_map().as_jobject()
  }
  m_audio_track_on_codec_format_changed_listener__on_codec_format_changed.invoke_void_obj_obj(
    self.0,
    audio_track.as_audio_track().as_jobject(),
    held1,
  )
}

///|
pub fn AudioTrack_OnCodecFormatChangedListener::on_codec_format_changed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioTrack_OnCodecFormatChangedListener::cast(
  obj : T,
) -> AudioTrack_OnCodecFormatChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioTrack$OnCodecFormatChangedListener.onCodecFormatChanged`.
pub fn AudioTrack_OnCodecFormatChangedListener::implement(
  on_codec_format_changed : (AudioTrack, AudioMetadataReadMap?) -> Unit raise?,
) -> AudioTrack_OnCodecFormatChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioTrack$OnCodecFormatChangedListener"],
    (__sig, __args) => {
      if __sig ==
        "onCodecFormatChanged(Landroid/media/AudioTrack;Landroid/media/AudioMetadataReadMap;)V" &&
        __args.length() >= 2 {
        let __a0 : AudioTrack = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            AudioTrack::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => AudioTrack::from_jobject(obj)
        }
        let __a1 : AudioMetadataReadMap? = match __args[1] {
          None => None
          Some(obj) => Some(AudioMetadataReadMap::from_jobject(obj))
        }
        on_codec_format_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  AudioTrack_OnCodecFormatChangedListener::from_jobject(__proxy)
}

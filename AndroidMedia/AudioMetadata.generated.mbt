///|
/// AudioMetadata class is used to manage typed key-value pairs for configuration and capability requests within the Audio Framework.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata>
/// java: android.media.AudioMetadata
pub struct AudioMetadata(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioMetadata with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioMetadata with fn from_jobject(obj) {
  AudioMetadata(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioMetadata with fn static_class_name() {
  Some(b"android/media/AudioMetadata")
}

///|
pub impl Eq for AudioMetadata with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioMetadata with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioMetadata with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioMetadata with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioMetadata with Eq::{equal, not_equal}

///|
pub extend AudioMetadata with Hash::{hash_combine, hash}

///|
pub extend AudioMetadata with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioMetadata with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioMetadata",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioMetadata with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioMetadata {
  fn as_audio_metadata(Self) -> AudioMetadata
}

///|
pub impl IsAudioMetadata for AudioMetadata with fn as_audio_metadata(self) {
  self
}

///|
pub extend AudioMetadata with IsAudioMetadata::{as_audio_metadata}

///|
pub impl @JavaLang.IsObject for AudioMetadata with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioMetadata with @JavaLang.IsObject::{as_object}

///|
let m_audio_metadata__create_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMetadata", b"createMap", b"()Landroid/media/AudioMetadataMap;",
  true,
)

///|
/// Creates a `AudioMetadataMap` suitable for adding keys.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata#createMap()>
pub fn AudioMetadata::create_map() -> AudioMetadataMap raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_metadata__create_map.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioMetadataMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadataMap::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata::create_map_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioMetadata::cast(
  obj : T,
) -> AudioMetadata? {
  @JniRuntime.cast(obj.as_jobject())
}

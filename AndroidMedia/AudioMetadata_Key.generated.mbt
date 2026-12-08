///|
/// Key interface for the `AudioMetadata` map.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Key>
/// java: android.media.AudioMetadata$Key
pub struct AudioMetadata_Key[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AudioMetadata_Key[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AudioMetadata_Key[T] with fn from_jobject(
  obj,
) {
  AudioMetadata_Key(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AudioMetadata_Key[T] with fn static_class_name() {
  Some(b"android/media/AudioMetadata$Key")
}

///|
pub impl[T] Eq for AudioMetadata_Key[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AudioMetadata_Key[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AudioMetadata_Key[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioMetadata_Key with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioMetadata_Key with Eq::{equal, not_equal}

///|
pub extend AudioMetadata_Key with Hash::{hash_combine, hash}

///|
pub extend AudioMetadata_Key with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for AudioMetadata_Key[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioMetadata_Key",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioMetadata_Key with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioMetadata_Key {
  fn as_audio_metadata_key(Self) -> AudioMetadata_Key[@JniRuntime.JObject]
}

///|
pub impl[T] IsAudioMetadata_Key for AudioMetadata_Key[T] with fn as_audio_metadata_key(
  self,
) {
  AudioMetadata_Key::from_jobject(self.0)
}

///|
pub extend AudioMetadata_Key with IsAudioMetadata_Key::{as_audio_metadata_key}

///|
pub impl[T] @JavaLang.IsObject for AudioMetadata_Key[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioMetadata_Key with @JavaLang.IsObject::{as_object}

///|
let m_audio_metadata_key__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMetadata$Key", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the internal name of the key.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Key#getName()>
pub fn[T] AudioMetadata_Key::name(
  self : AudioMetadata_Key[T],
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_metadata_key__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn AudioMetadata_Key::name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_metadata_key__value_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMetadata$Key", b"getValueClass", b"()Ljava/lang/Class;", false,
)

///|
/// Returns the class type `T` of the associated value.
/// signature: ()Ljava/lang/Class<TT;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadata.Key#getValueClass()>
pub fn[T] AudioMetadata_Key::value_class(
  self : AudioMetadata_Key[T],
) -> @JavaLang.Class[T] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_metadata_key__value_class.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Class::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Class::from_jobject(obj)
  }
}

///|
pub fn AudioMetadata_Key::value_class_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AudioMetadata_Key::cast(
  obj : W,
) -> AudioMetadata_Key[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// A read only `Map`-style interface of `AudioMetadata.Key` value pairs used for `AudioMetadata`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataReadMap>
/// java: android.media.AudioMetadataReadMap
pub struct AudioMetadataReadMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioMetadataReadMap with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioMetadataReadMap with fn from_jobject(
  obj,
) {
  AudioMetadataReadMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioMetadataReadMap with fn static_class_name() {
  Some(b"android/media/AudioMetadataReadMap")
}

///|
pub impl Eq for AudioMetadataReadMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioMetadataReadMap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioMetadataReadMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioMetadataReadMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioMetadataReadMap with Eq::{equal, not_equal}

///|
pub extend AudioMetadataReadMap with Hash::{hash_combine, hash}

///|
pub extend AudioMetadataReadMap with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioMetadataReadMap with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioMetadataReadMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioMetadataReadMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioMetadataReadMap {
  fn as_audio_metadata_read_map(Self) -> AudioMetadataReadMap
}

///|
pub impl IsAudioMetadataReadMap for AudioMetadataReadMap with fn as_audio_metadata_read_map(
  self,
) {
  self
}

///|
pub extend AudioMetadataReadMap with IsAudioMetadataReadMap::{
  as_audio_metadata_read_map,
}

///|
pub impl @JavaLang.IsObject for AudioMetadataReadMap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioMetadataReadMap with @JavaLang.IsObject::{as_object}

///|
let m_audio_metadata_read_map__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMetadataReadMap", b"containsKey", b"(Landroid/media/AudioMetadata$Key;)Z",
  false,
)

///|
/// Returns true if the key exists in the map.
/// signature: <T:Ljava/lang/Object;>(Landroid/media/AudioMetadata$Key<TT;>;)Z
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataReadMap#containsKey(android.media.AudioMetadata.Key)>
pub fn[W : IsAudioMetadata_Key] AudioMetadataReadMap::contains_key(
  self : AudioMetadataReadMap,
  key : W,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_metadata_read_map__contains_key.invoke_bool_obj(
    self.0,
    key.as_audio_metadata_key().as_jobject(),
  )
  value
}

///|
pub fn AudioMetadataReadMap::contains_key_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_metadata_read_map__dup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMetadataReadMap", b"dup", b"()Landroid/media/AudioMetadataMap;",
  false,
)

///|
/// Returns a copy of the map.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataReadMap#dup()>
pub fn AudioMetadataReadMap::dup(
  self : AudioMetadataReadMap,
) -> AudioMetadataMap raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_metadata_read_map__dup.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioMetadataMap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMetadataMap::from_jobject(obj)
  }
}

///|
pub fn AudioMetadataReadMap::dup_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_metadata_read_map__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMetadataReadMap", b"get", b"(Landroid/media/AudioMetadata$Key;)Ljava/lang/Object;",
  false,
)

///|
/// Returns the value associated with the key.
/// signature: <T:Ljava/lang/Object;>(Landroid/media/AudioMetadata$Key<TT;>;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataReadMap#get(android.media.AudioMetadata.Key)>
pub fn[T : @JniRuntime.JavaObject] AudioMetadataReadMap::get(
  self : AudioMetadataReadMap,
  key : AudioMetadata_Key[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_metadata_read_map__get.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn AudioMetadataReadMap::get_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_metadata_read_map__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMetadataReadMap", b"size", b"()I", false,
)

///|
/// Returns the number of elements in the map.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataReadMap#size()>
pub fn AudioMetadataReadMap::size(
  self : AudioMetadataReadMap,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_metadata_read_map__size.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioMetadataReadMap::size_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioMetadataReadMap::cast(
  obj : T,
) -> AudioMetadataReadMap? {
  @JniRuntime.cast(obj.as_jobject())
}

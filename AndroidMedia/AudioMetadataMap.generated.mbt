///|
/// AudioMetadataMap is a writeable `Map`-style interface of `AudioMetadata.Key` value pairs.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataMap>
/// java: android.media.AudioMetadataMap
pub struct AudioMetadataMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioMetadataMap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioMetadataMap with fn from_jobject(obj) {
  AudioMetadataMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioMetadataMap with fn static_class_name() {
  Some(b"android/media/AudioMetadataMap")
}

///|
pub impl Eq for AudioMetadataMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioMetadataMap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioMetadataMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioMetadataMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioMetadataMap with Eq::{equal, not_equal}

///|
pub extend AudioMetadataMap with Hash::{hash_combine, hash}

///|
pub extend AudioMetadataMap with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioMetadataMap with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioMetadataMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioMetadataMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioMetadataMap {
  fn as_audio_metadata_map(Self) -> AudioMetadataMap
}

///|
pub impl IsAudioMetadataMap for AudioMetadataMap with fn as_audio_metadata_map(
  self,
) {
  self
}

///|
pub extend AudioMetadataMap with IsAudioMetadataMap::{as_audio_metadata_map}

///|
pub impl IsAudioMetadataReadMap for AudioMetadataMap with fn as_audio_metadata_read_map(
  self,
) {
  AudioMetadataReadMap::from_jobject(self.0)
}

///|
pub extend AudioMetadataMap with IsAudioMetadataReadMap::{
  as_audio_metadata_read_map,
}

///|
pub impl @JavaLang.IsObject for AudioMetadataMap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioMetadataMap with @JavaLang.IsObject::{as_object}

///|
let m_audio_metadata_map__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMetadataMap", b"remove", b"(Landroid/media/AudioMetadata$Key;)Ljava/lang/Object;",
  false,
)

///|
/// Removes the value associated with the key.
/// signature: <T:Ljava/lang/Object;>(Landroid/media/AudioMetadata$Key<TT;>;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataMap#remove(android.media.AudioMetadata.Key)>
pub fn[T : @JniRuntime.JavaObject] AudioMetadataMap::remove(
  self : AudioMetadataMap,
  key : AudioMetadata_Key[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_metadata_map__remove.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn AudioMetadataMap::remove_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_metadata_map__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMetadataMap", b"set", b"(Landroid/media/AudioMetadata$Key;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Sets a value for the key.
/// signature: <T:Ljava/lang/Object;>(Landroid/media/AudioMetadata$Key<TT;>;TT;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataMap#set(android.media.AudioMetadata.Key,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] AudioMetadataMap::set(
  self : AudioMetadataMap,
  key : AudioMetadata_Key[T],
  value : T,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_metadata_map__set.invoke_obj_obj_obj(
    self.0,
    key.as_jobject(),
    value.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn AudioMetadataMap::set_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioMetadataMap::cast(
  obj : T,
) -> AudioMetadataMap? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns true if the key exists in the map.
/// signature: <T:Ljava/lang/Object;>(Landroid/media/AudioMetadata$Key<TT;>;)Z
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataReadMap#containsKey(android.media.AudioMetadata.Key)>
pub fn[W : IsAudioMetadata_Key] AudioMetadataMap::contains_key(
  self : AudioMetadataMap,
  key : W,
) -> Bool raise @JniRuntime.JniError {
  self.as_audio_metadata_read_map().contains_key(key)
}

///|
/// Returns a copy of the map.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataReadMap#dup()>
pub fn AudioMetadataMap::dup(
  self : AudioMetadataMap,
) -> AudioMetadataMap raise @JniRuntime.JniError {
  self.as_audio_metadata_read_map().dup()
}

///|
/// Returns the value associated with the key.
/// signature: <T:Ljava/lang/Object;>(Landroid/media/AudioMetadata$Key<TT;>;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataReadMap#get(android.media.AudioMetadata.Key)>
pub fn[T : @JniRuntime.JavaObject] AudioMetadataMap::get(
  self : AudioMetadataMap,
  key : AudioMetadata_Key[T],
) -> T? raise @JniRuntime.JniError {
  self.as_audio_metadata_read_map().get(key)
}

///|
/// Returns the number of elements in the map.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMetadataReadMap#size()>
pub fn AudioMetadataMap::size(
  self : AudioMetadataMap,
) -> Int32 raise @JniRuntime.JniError {
  self.as_audio_metadata_read_map().size()
}

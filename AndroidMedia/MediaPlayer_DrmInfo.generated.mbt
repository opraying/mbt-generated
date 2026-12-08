///|
/// Encapsulates the DRM properties of the source.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.DrmInfo>
/// java: android.media.MediaPlayer$DrmInfo
pub struct MediaPlayer_DrmInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_DrmInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_DrmInfo with fn from_jobject(
  obj,
) {
  MediaPlayer_DrmInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_DrmInfo with fn static_class_name() {
  Some(b"android/media/MediaPlayer$DrmInfo")
}

///|
pub impl Eq for MediaPlayer_DrmInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_DrmInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_DrmInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_DrmInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_DrmInfo with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_DrmInfo with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_DrmInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_DrmInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaPlayer_DrmInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_DrmInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_DrmInfo {
  fn as_media_player_drm_info(Self) -> MediaPlayer_DrmInfo
}

///|
pub impl IsMediaPlayer_DrmInfo for MediaPlayer_DrmInfo with fn as_media_player_drm_info(
  self,
) {
  self
}

///|
pub extend MediaPlayer_DrmInfo with IsMediaPlayer_DrmInfo::{
  as_media_player_drm_info,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_DrmInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_DrmInfo with @JavaLang.IsObject::{as_object}

///|
let m_media_player_drm_info__pssh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$DrmInfo", b"getPssh", b"()Ljava/util/Map;", false,
)

///|
/// Returns the PSSH info of the data source for each supported DRM scheme.
/// signature: ()Ljava/util/Map<Ljava/util/UUID;[B>;
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.DrmInfo#getPssh()>
pub fn MediaPlayer_DrmInfo::pssh(
  self : MediaPlayer_DrmInfo,
) -> @JavaUtil.Map[@JavaUtil.UUID, @JniRuntime.JObject]? {
  let value = m_media_player_drm_info__pssh.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_media_player_drm_info__supported_schemes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$DrmInfo", b"getSupportedSchemes", b"()[Ljava/util/UUID;",
  false,
)

///|
/// Returns the intersection of the data source and the device DRM schemes.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.DrmInfo#getSupportedSchemes()>
pub fn MediaPlayer_DrmInfo::supported_schemes(
  self : MediaPlayer_DrmInfo,
) -> @JniRuntime.JObjectArray[@JavaUtil.UUID]? {
  let value = m_media_player_drm_info__supported_schemes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_DrmInfo::cast(
  obj : T,
) -> MediaPlayer_DrmInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Describes the conditional access system used to scramble a track.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor.CasInfo>
/// java: android.media.MediaExtractor$CasInfo
pub struct MediaExtractor_CasInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaExtractor_CasInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaExtractor_CasInfo with fn from_jobject(
  obj,
) {
  MediaExtractor_CasInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaExtractor_CasInfo with fn static_class_name() {
  Some(b"android/media/MediaExtractor$CasInfo")
}

///|
pub impl Eq for MediaExtractor_CasInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaExtractor_CasInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaExtractor_CasInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaExtractor_CasInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaExtractor_CasInfo with Eq::{equal, not_equal}

///|
pub extend MediaExtractor_CasInfo with Hash::{hash_combine, hash}

///|
pub extend MediaExtractor_CasInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaExtractor_CasInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaExtractor_CasInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaExtractor_CasInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaExtractor_CasInfo {
  fn as_media_extractor_cas_info(Self) -> MediaExtractor_CasInfo
}

///|
pub impl IsMediaExtractor_CasInfo for MediaExtractor_CasInfo with fn as_media_extractor_cas_info(
  self,
) {
  self
}

///|
pub extend MediaExtractor_CasInfo with IsMediaExtractor_CasInfo::{
  as_media_extractor_cas_info,
}

///|
pub impl @JavaLang.IsObject for MediaExtractor_CasInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaExtractor_CasInfo with @JavaLang.IsObject::{as_object}

///|
let m_media_extractor_cas_info__private_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor$CasInfo", b"getPrivateData", b"()[B", false,
)

///|
/// Retrieves the private data in the CA_Descriptor associated with a track.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor.CasInfo#getPrivateData()>
pub fn MediaExtractor_CasInfo::private_data(
  self : MediaExtractor_CasInfo,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_extractor_cas_info__private_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn MediaExtractor_CasInfo::private_data_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_extractor_cas_info__session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor$CasInfo", b"getSession", b"()Landroid/media/MediaCas$Session;",
  false,
)

///|
/// Retrieves the `MediaCas.Session` associated with a track.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor.CasInfo#getSession()>
pub fn MediaExtractor_CasInfo::session(
  self : MediaExtractor_CasInfo,
) -> MediaCas_Session? {
  let value = m_media_extractor_cas_info__session.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaCas_Session::from_jobject(obj))
  }
}

///|
let m_media_extractor_cas_info__system_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaExtractor$CasInfo", b"getSystemId", b"()I", false,
)

///|
/// Retrieves the system id of the conditional access system.
/// Docs: <https://developer.android.com/reference/android/media/MediaExtractor.CasInfo#getSystemId()>
pub fn MediaExtractor_CasInfo::system_id(
  self : MediaExtractor_CasInfo,
) -> Int32 {
  let value = m_media_extractor_cas_info__system_id.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaExtractor_CasInfo::cast(
  obj : T,
) -> MediaExtractor_CasInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Defines the status of a key.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyStatus>
/// java: android.media.MediaDrm$KeyStatus
pub struct MediaDrm_KeyStatus(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_KeyStatus with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_KeyStatus with fn from_jobject(obj) {
  MediaDrm_KeyStatus(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_KeyStatus with fn static_class_name() {
  Some(b"android/media/MediaDrm$KeyStatus")
}

///|
pub impl Eq for MediaDrm_KeyStatus with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_KeyStatus with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_KeyStatus with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_KeyStatus with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_KeyStatus with Eq::{equal, not_equal}

///|
pub extend MediaDrm_KeyStatus with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_KeyStatus with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_KeyStatus with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_KeyStatus",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_KeyStatus with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_KeyStatus {
  fn as_media_drm_key_status(Self) -> MediaDrm_KeyStatus
}

///|
pub impl IsMediaDrm_KeyStatus for MediaDrm_KeyStatus with fn as_media_drm_key_status(
  self,
) {
  self
}

///|
pub extend MediaDrm_KeyStatus with IsMediaDrm_KeyStatus::{
  as_media_drm_key_status,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_KeyStatus with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_KeyStatus with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyStatus#STATUS_EXPIRED>
pub const MediaDrm_KeyStatus_STATUS_EXPIRED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyStatus#STATUS_INTERNAL_ERROR>
pub const MediaDrm_KeyStatus_STATUS_INTERNAL_ERROR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyStatus#STATUS_OUTPUT_NOT_ALLOWED>
pub const MediaDrm_KeyStatus_STATUS_OUTPUT_NOT_ALLOWED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyStatus#STATUS_PENDING>
pub const MediaDrm_KeyStatus_STATUS_PENDING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyStatus#STATUS_USABLE>
pub const MediaDrm_KeyStatus_STATUS_USABLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyStatus#STATUS_USABLE_IN_FUTURE>
pub const MediaDrm_KeyStatus_STATUS_USABLE_IN_FUTURE : Int32 = 5

///|
let m_media_drm_key_status__key_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$KeyStatus", b"getKeyId", b"()[B", false,
)

///|
/// Returns the id for the key
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyStatus#getKeyId()>
pub fn MediaDrm_KeyStatus::key_id(
  self : MediaDrm_KeyStatus,
) -> @JniRuntime.JByteArray {
  let value = m_media_drm_key_status__key_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_media_drm_key_status__status_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$KeyStatus", b"getStatusCode", b"()I", false,
)

///|
/// Returns the status code for the key
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyStatus#getStatusCode()>
pub fn MediaDrm_KeyStatus::status_code(self : MediaDrm_KeyStatus) -> Int32 {
  let value = m_media_drm_key_status__status_code.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_KeyStatus::cast(
  obj : T,
) -> MediaDrm_KeyStatus? {
  @JniRuntime.cast(obj.as_jobject())
}

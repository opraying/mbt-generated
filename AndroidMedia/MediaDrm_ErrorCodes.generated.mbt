///|
/// Error codes that may be returned from MediaDrmStateException#getErrorCode()} and MediaCodec.CryptoException#getErrorCode()}
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes>
/// java: android.media.MediaDrm$ErrorCodes
pub struct MediaDrm_ErrorCodes(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_ErrorCodes with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_ErrorCodes with fn from_jobject(
  obj,
) {
  MediaDrm_ErrorCodes(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_ErrorCodes with fn static_class_name() {
  Some(b"android/media/MediaDrm$ErrorCodes")
}

///|
pub impl Eq for MediaDrm_ErrorCodes with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_ErrorCodes with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_ErrorCodes with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_ErrorCodes with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_ErrorCodes with Eq::{equal, not_equal}

///|
pub extend MediaDrm_ErrorCodes with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_ErrorCodes with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_ErrorCodes with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_ErrorCodes",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_ErrorCodes with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_ErrorCodes {
  fn as_media_drm_error_codes(Self) -> MediaDrm_ErrorCodes
}

///|
pub impl IsMediaDrm_ErrorCodes for MediaDrm_ErrorCodes with fn as_media_drm_error_codes(
  self,
) {
  self
}

///|
pub extend MediaDrm_ErrorCodes with IsMediaDrm_ErrorCodes::{
  as_media_drm_error_codes,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_ErrorCodes with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_ErrorCodes with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_CERTIFICATE_MALFORMED>
pub const MediaDrm_ErrorCodes_ERROR_CERTIFICATE_MALFORMED : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_CERTIFICATE_MISSING>
pub const MediaDrm_ErrorCodes_ERROR_CERTIFICATE_MISSING : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_CRYPTO_LIBRARY>
pub const MediaDrm_ErrorCodes_ERROR_CRYPTO_LIBRARY : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_FRAME_TOO_LARGE>
pub const MediaDrm_ErrorCodes_ERROR_FRAME_TOO_LARGE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_GENERIC_OEM>
pub const MediaDrm_ErrorCodes_ERROR_GENERIC_OEM : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_GENERIC_PLUGIN>
pub const MediaDrm_ErrorCodes_ERROR_GENERIC_PLUGIN : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_INIT_DATA>
pub const MediaDrm_ErrorCodes_ERROR_INIT_DATA : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_INSUFFICIENT_OUTPUT_PROTECTION>
pub const MediaDrm_ErrorCodes_ERROR_INSUFFICIENT_OUTPUT_PROTECTION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_INSUFFICIENT_SECURITY>
pub const MediaDrm_ErrorCodes_ERROR_INSUFFICIENT_SECURITY : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_KEY_EXPIRED>
pub const MediaDrm_ErrorCodes_ERROR_KEY_EXPIRED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_KEY_NOT_LOADED>
pub const MediaDrm_ErrorCodes_ERROR_KEY_NOT_LOADED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_LICENSE_PARSE>
pub const MediaDrm_ErrorCodes_ERROR_LICENSE_PARSE : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_LICENSE_POLICY>
pub const MediaDrm_ErrorCodes_ERROR_LICENSE_POLICY : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_LICENSE_RELEASE>
pub const MediaDrm_ErrorCodes_ERROR_LICENSE_RELEASE : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_LICENSE_REQUEST_REJECTED>
pub const MediaDrm_ErrorCodes_ERROR_LICENSE_REQUEST_REJECTED : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_LICENSE_RESTORE>
pub const MediaDrm_ErrorCodes_ERROR_LICENSE_RESTORE : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_LICENSE_STATE>
pub const MediaDrm_ErrorCodes_ERROR_LICENSE_STATE : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_LOST_STATE>
pub const MediaDrm_ErrorCodes_ERROR_LOST_STATE : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_MEDIA_FRAMEWORK>
pub const MediaDrm_ErrorCodes_ERROR_MEDIA_FRAMEWORK : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_NO_KEY>
pub const MediaDrm_ErrorCodes_ERROR_NO_KEY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_PROVISIONING_CERTIFICATE>
pub const MediaDrm_ErrorCodes_ERROR_PROVISIONING_CERTIFICATE : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_PROVISIONING_CONFIG>
pub const MediaDrm_ErrorCodes_ERROR_PROVISIONING_CONFIG : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_PROVISIONING_PARSE>
pub const MediaDrm_ErrorCodes_ERROR_PROVISIONING_PARSE : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_PROVISIONING_REQUEST_REJECTED>
pub const MediaDrm_ErrorCodes_ERROR_PROVISIONING_REQUEST_REJECTED : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_PROVISIONING_RETRY>
pub const MediaDrm_ErrorCodes_ERROR_PROVISIONING_RETRY : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_RESOURCE_BUSY>
pub const MediaDrm_ErrorCodes_ERROR_RESOURCE_BUSY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_RESOURCE_CONTENTION>
pub const MediaDrm_ErrorCodes_ERROR_RESOURCE_CONTENTION : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_SECURE_STOP_RELEASE>
pub const MediaDrm_ErrorCodes_ERROR_SECURE_STOP_RELEASE : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_SESSION_NOT_OPENED>
pub const MediaDrm_ErrorCodes_ERROR_SESSION_NOT_OPENED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_STORAGE_READ>
pub const MediaDrm_ErrorCodes_ERROR_STORAGE_READ : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_STORAGE_WRITE>
pub const MediaDrm_ErrorCodes_ERROR_STORAGE_WRITE : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_UNKNOWN>
pub const MediaDrm_ErrorCodes_ERROR_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_UNSUPPORTED_OPERATION>
pub const MediaDrm_ErrorCodes_ERROR_UNSUPPORTED_OPERATION : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ErrorCodes#ERROR_ZERO_SUBSAMPLES>
pub const MediaDrm_ErrorCodes_ERROR_ZERO_SUBSAMPLES : Int32 = 33

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_ErrorCodes::cast(
  obj : T,
) -> MediaDrm_ErrorCodes? {
  @JniRuntime.cast(obj.as_jobject())
}

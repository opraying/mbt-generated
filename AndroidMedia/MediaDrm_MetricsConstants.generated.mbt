///|
/// Definitions for the metrics that are reported via the `#getMetrics` call.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants>
/// java: android.media.MediaDrm$MetricsConstants
pub struct MediaDrm_MetricsConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_MetricsConstants with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_MetricsConstants with fn from_jobject(
  obj,
) {
  MediaDrm_MetricsConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_MetricsConstants with fn static_class_name() {
  Some(b"android/media/MediaDrm$MetricsConstants")
}

///|
pub impl Eq for MediaDrm_MetricsConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_MetricsConstants with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_MetricsConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_MetricsConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_MetricsConstants with Eq::{equal, not_equal}

///|
pub extend MediaDrm_MetricsConstants with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_MetricsConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_MetricsConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_MetricsConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_MetricsConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_MetricsConstants {
  fn as_media_drm_metrics_constants(Self) -> MediaDrm_MetricsConstants
}

///|
pub impl IsMediaDrm_MetricsConstants for MediaDrm_MetricsConstants with fn as_media_drm_metrics_constants(
  self,
) {
  self
}

///|
pub extend MediaDrm_MetricsConstants with IsMediaDrm_MetricsConstants::{
  as_media_drm_metrics_constants,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_MetricsConstants with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_MetricsConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#CLOSE_SESSION_ERROR_COUNT>
pub const MediaDrm_MetricsConstants_CLOSE_SESSION_ERROR_COUNT : String = "drm.mediadrm.close_session.error.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#CLOSE_SESSION_ERROR_LIST>
pub const MediaDrm_MetricsConstants_CLOSE_SESSION_ERROR_LIST : String = "drm.mediadrm.close_session.error.list"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#CLOSE_SESSION_OK_COUNT>
pub const MediaDrm_MetricsConstants_CLOSE_SESSION_OK_COUNT : String = "drm.mediadrm.close_session.ok.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#EVENT_KEY_EXPIRED_COUNT>
pub const MediaDrm_MetricsConstants_EVENT_KEY_EXPIRED_COUNT : String = "drm.mediadrm.event.KEY_EXPIRED.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#EVENT_KEY_NEEDED_COUNT>
pub const MediaDrm_MetricsConstants_EVENT_KEY_NEEDED_COUNT : String = "drm.mediadrm.event.KEY_NEEDED.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#EVENT_PROVISION_REQUIRED_COUNT>
pub const MediaDrm_MetricsConstants_EVENT_PROVISION_REQUIRED_COUNT : String = "drm.mediadrm.event.PROVISION_REQUIRED.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#EVENT_SESSION_RECLAIMED_COUNT>
pub const MediaDrm_MetricsConstants_EVENT_SESSION_RECLAIMED_COUNT : String = "drm.mediadrm.event.SESSION_RECLAIMED.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#EVENT_VENDOR_DEFINED_COUNT>
pub const MediaDrm_MetricsConstants_EVENT_VENDOR_DEFINED_COUNT : String = "drm.mediadrm.event.VENDOR_DEFINED.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#GET_DEVICE_UNIQUE_ID_ERROR_COUNT>
pub const MediaDrm_MetricsConstants_GET_DEVICE_UNIQUE_ID_ERROR_COUNT : String = "drm.mediadrm.get_device_unique_id.error.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#GET_DEVICE_UNIQUE_ID_ERROR_LIST>
pub const MediaDrm_MetricsConstants_GET_DEVICE_UNIQUE_ID_ERROR_LIST : String = "drm.mediadrm.get_device_unique_id.error.list"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#GET_DEVICE_UNIQUE_ID_OK_COUNT>
pub const MediaDrm_MetricsConstants_GET_DEVICE_UNIQUE_ID_OK_COUNT : String = "drm.mediadrm.get_device_unique_id.ok.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#GET_KEY_REQUEST_ERROR_COUNT>
pub const MediaDrm_MetricsConstants_GET_KEY_REQUEST_ERROR_COUNT : String = "drm.mediadrm.get_key_request.error.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#GET_KEY_REQUEST_ERROR_LIST>
pub const MediaDrm_MetricsConstants_GET_KEY_REQUEST_ERROR_LIST : String = "drm.mediadrm.get_key_request.error.list"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#GET_KEY_REQUEST_OK_COUNT>
pub const MediaDrm_MetricsConstants_GET_KEY_REQUEST_OK_COUNT : String = "drm.mediadrm.get_key_request.ok.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#GET_KEY_REQUEST_OK_TIME_MICROS>
pub const MediaDrm_MetricsConstants_GET_KEY_REQUEST_OK_TIME_MICROS : String = "drm.mediadrm.get_key_request.ok.average_time_micros"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#GET_PROVISION_REQUEST_ERROR_COUNT>
pub const MediaDrm_MetricsConstants_GET_PROVISION_REQUEST_ERROR_COUNT : String = "drm.mediadrm.get_provision_request.error.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#GET_PROVISION_REQUEST_ERROR_LIST>
pub const MediaDrm_MetricsConstants_GET_PROVISION_REQUEST_ERROR_LIST : String = "drm.mediadrm.get_provision_request.error.list"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#GET_PROVISION_REQUEST_OK_COUNT>
pub const MediaDrm_MetricsConstants_GET_PROVISION_REQUEST_OK_COUNT : String = "drm.mediadrm.get_provision_request.ok.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#KEY_STATUS_EXPIRED_COUNT>
pub const MediaDrm_MetricsConstants_KEY_STATUS_EXPIRED_COUNT : String = "drm.mediadrm.key_status.EXPIRED.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#KEY_STATUS_INTERNAL_ERROR_COUNT>
pub const MediaDrm_MetricsConstants_KEY_STATUS_INTERNAL_ERROR_COUNT : String = "drm.mediadrm.key_status.INTERNAL_ERROR.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#KEY_STATUS_OUTPUT_NOT_ALLOWED_COUNT>
pub const MediaDrm_MetricsConstants_KEY_STATUS_OUTPUT_NOT_ALLOWED_COUNT : String = "drm.mediadrm.key_status_change.OUTPUT_NOT_ALLOWED.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#KEY_STATUS_PENDING_COUNT>
pub const MediaDrm_MetricsConstants_KEY_STATUS_PENDING_COUNT : String = "drm.mediadrm.key_status_change.PENDING.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#KEY_STATUS_USABLE_COUNT>
pub const MediaDrm_MetricsConstants_KEY_STATUS_USABLE_COUNT : String = "drm.mediadrm.key_status_change.USABLE.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#OPEN_SESSION_ERROR_COUNT>
pub const MediaDrm_MetricsConstants_OPEN_SESSION_ERROR_COUNT : String = "drm.mediadrm.open_session.error.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#OPEN_SESSION_ERROR_LIST>
pub const MediaDrm_MetricsConstants_OPEN_SESSION_ERROR_LIST : String = "drm.mediadrm.open_session.error.list"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#OPEN_SESSION_OK_COUNT>
pub const MediaDrm_MetricsConstants_OPEN_SESSION_OK_COUNT : String = "drm.mediadrm.open_session.ok.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#PROVIDE_KEY_RESPONSE_ERROR_COUNT>
pub const MediaDrm_MetricsConstants_PROVIDE_KEY_RESPONSE_ERROR_COUNT : String = "drm.mediadrm.provide_key_response.error.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#PROVIDE_KEY_RESPONSE_ERROR_LIST>
pub const MediaDrm_MetricsConstants_PROVIDE_KEY_RESPONSE_ERROR_LIST : String = "drm.mediadrm.provide_key_response.error.list"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#PROVIDE_KEY_RESPONSE_OK_COUNT>
pub const MediaDrm_MetricsConstants_PROVIDE_KEY_RESPONSE_OK_COUNT : String = "drm.mediadrm.provide_key_response.ok.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#PROVIDE_KEY_RESPONSE_OK_TIME_MICROS>
pub const MediaDrm_MetricsConstants_PROVIDE_KEY_RESPONSE_OK_TIME_MICROS : String = "drm.mediadrm.provide_key_response.ok.average_time_micros"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#PROVIDE_PROVISION_RESPONSE_ERROR_COUNT>
pub const MediaDrm_MetricsConstants_PROVIDE_PROVISION_RESPONSE_ERROR_COUNT : String = "drm.mediadrm.provide_provision_response.error.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#PROVIDE_PROVISION_RESPONSE_ERROR_LIST>
pub const MediaDrm_MetricsConstants_PROVIDE_PROVISION_RESPONSE_ERROR_LIST : String = "drm.mediadrm.provide_provision_response.error.list"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#PROVIDE_PROVISION_RESPONSE_OK_COUNT>
pub const MediaDrm_MetricsConstants_PROVIDE_PROVISION_RESPONSE_OK_COUNT : String = "drm.mediadrm.provide_provision_response.ok.count"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#SESSION_END_TIMES_MS>
pub const MediaDrm_MetricsConstants_SESSION_END_TIMES_MS : String = "drm.mediadrm.session_end_times_ms"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.MetricsConstants#SESSION_START_TIMES_MS>
pub const MediaDrm_MetricsConstants_SESSION_START_TIMES_MS : String = "drm.mediadrm.session_start_times_ms"

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_MetricsConstants::cast(
  obj : T,
) -> MediaDrm_MetricsConstants? {
  @JniRuntime.cast(obj.as_jobject())
}

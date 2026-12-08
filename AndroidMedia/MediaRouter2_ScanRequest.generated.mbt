///|
/// Represents a set of parameters for scanning requests.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.ScanRequest>
/// java: android.media.MediaRouter2$ScanRequest
pub struct MediaRouter2_ScanRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ScanRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ScanRequest with fn from_jobject(
  obj,
) {
  MediaRouter2_ScanRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ScanRequest with fn static_class_name() {
  Some(b"android/media/MediaRouter2$ScanRequest")
}

///|
pub impl Eq for MediaRouter2_ScanRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter2_ScanRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter2_ScanRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter2_ScanRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter2_ScanRequest with Eq::{equal, not_equal}

///|
pub extend MediaRouter2_ScanRequest with Hash::{hash_combine, hash}

///|
pub extend MediaRouter2_ScanRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter2_ScanRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter2_ScanRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter2_ScanRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter2_ScanRequest {
  fn as_media_router2_scan_request(Self) -> MediaRouter2_ScanRequest
}

///|
pub impl IsMediaRouter2_ScanRequest for MediaRouter2_ScanRequest with fn as_media_router2_scan_request(
  self,
) {
  self
}

///|
pub extend MediaRouter2_ScanRequest with IsMediaRouter2_ScanRequest::{
  as_media_router2_scan_request,
}

///|
pub impl @JavaLang.IsObject for MediaRouter2_ScanRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter2_ScanRequest with @JavaLang.IsObject::{as_object}

///|
let m_media_router2_scan_request__is_screen_off_scan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRouter2$ScanRequest", b"isScreenOffScan", b"()Z", false,
)

///|
/// Returns whether the scan request corresponds to a screen-off scan.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.ScanRequest#isScreenOffScan()>
pub fn MediaRouter2_ScanRequest::is_screen_off_scan(
  self : MediaRouter2_ScanRequest,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_router2_scan_request__is_screen_off_scan.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn MediaRouter2_ScanRequest::is_screen_off_scan_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter2_ScanRequest::cast(
  obj : T,
) -> MediaRouter2_ScanRequest? {
  @JniRuntime.cast(obj.as_jobject())
}

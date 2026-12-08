///|
/// A @`Throwable` thrown from `MediaDrm` or @`MediaCrypto` APIs
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmThrowable>
/// java: android.media.MediaDrmThrowable
pub struct MediaDrmThrowable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrmThrowable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrmThrowable with fn from_jobject(obj) {
  MediaDrmThrowable(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrmThrowable with fn static_class_name() {
  Some(b"android/media/MediaDrmThrowable")
}

///|
pub impl Eq for MediaDrmThrowable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrmThrowable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrmThrowable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrmThrowable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrmThrowable with Eq::{equal, not_equal}

///|
pub extend MediaDrmThrowable with Hash::{hash_combine, hash}

///|
pub extend MediaDrmThrowable with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrmThrowable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrmThrowable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrmThrowable with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrmThrowable {
  fn as_media_drm_throwable(Self) -> MediaDrmThrowable
}

///|
pub impl IsMediaDrmThrowable for MediaDrmThrowable with fn as_media_drm_throwable(
  self,
) {
  self
}

///|
pub extend MediaDrmThrowable with IsMediaDrmThrowable::{as_media_drm_throwable}

///|
pub impl @JavaLang.IsObject for MediaDrmThrowable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrmThrowable with @JavaLang.IsObject::{as_object}

///|
let m_media_drm_throwable__error_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrmThrowable", b"getErrorContext", b"()I", false,
)

///|
/// Returns `MediaDrm` plugin vendor defined error context associated with this MediaDrmThrowable}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmThrowable#getErrorContext()>
pub fn MediaDrmThrowable::error_context(
  self : MediaDrmThrowable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_throwable__error_context.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrmThrowable::error_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_drm_throwable__oem_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrmThrowable", b"getOemError", b"()I", false,
)

///|
/// Returns OEM or SOC specific error code associated with this MediaDrmThrowable}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmThrowable#getOemError()>
pub fn MediaDrmThrowable::oem_error(
  self : MediaDrmThrowable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_throwable__oem_error.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrmThrowable::oem_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_media_drm_throwable__vendor_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrmThrowable", b"getVendorError", b"()I", false,
)

///|
/// Returns `MediaDrm` plugin vendor defined error code associated with this MediaDrmThrowable}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrmThrowable#getVendorError()>
pub fn MediaDrmThrowable::vendor_error(
  self : MediaDrmThrowable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_media_drm_throwable__vendor_error.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrmThrowable::vendor_error_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrmThrowable::cast(
  obj : T,
) -> MediaDrmThrowable? {
  @JniRuntime.cast(obj.as_jobject())
}

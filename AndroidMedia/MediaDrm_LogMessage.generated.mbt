///|
/// A `LogMessage` records an event in the `MediaDrm` framework or vendor plugin.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.LogMessage>
/// java: android.media.MediaDrm$LogMessage
pub struct MediaDrm_LogMessage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_LogMessage with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_LogMessage with fn from_jobject(
  obj,
) {
  MediaDrm_LogMessage(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_LogMessage with fn static_class_name() {
  Some(b"android/media/MediaDrm$LogMessage")
}

///|
pub impl Eq for MediaDrm_LogMessage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_LogMessage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_LogMessage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_LogMessage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_LogMessage with Eq::{equal, not_equal}

///|
pub extend MediaDrm_LogMessage with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_LogMessage with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_LogMessage with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_LogMessage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_LogMessage with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_LogMessage {
  fn as_media_drm_log_message(Self) -> MediaDrm_LogMessage
}

///|
pub impl IsMediaDrm_LogMessage for MediaDrm_LogMessage with fn as_media_drm_log_message(
  self,
) {
  self
}

///|
pub extend MediaDrm_LogMessage with IsMediaDrm_LogMessage::{
  as_media_drm_log_message,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_LogMessage with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_LogMessage with @JavaLang.IsObject::{as_object}

///|
let m_media_drm_log_message__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$LogMessage", b"getMessage", b"()Ljava/lang/String;", false,
)

///|
/// Description of the recorded event.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.LogMessage#getMessage()>
pub fn MediaDrm_LogMessage::message(
  self : MediaDrm_LogMessage,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_drm_log_message__message.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaDrm_LogMessage::message_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_drm_log_message__priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$LogMessage", b"getPriority", b"()I", false,
)

///|
/// Priority of the recorded event.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.LogMessage#getPriority()>
pub fn MediaDrm_LogMessage::priority(
  self : MediaDrm_LogMessage,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_drm_log_message__priority.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaDrm_LogMessage::priority_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_drm_log_message__timestamp_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$LogMessage", b"getTimestampMillis", b"()J", false,
)

///|
/// Timing of the recorded event measured in milliseconds since the Epoch, 1970-01-01 00:00:00 +0000 (UTC).
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.LogMessage#getTimestampMillis()>
pub fn MediaDrm_LogMessage::timestamp_millis(
  self : MediaDrm_LogMessage,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_drm_log_message__timestamp_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn MediaDrm_LogMessage::timestamp_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_drm_log_message__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$LogMessage", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.LogMessage#toString()>
pub fn MediaDrm_LogMessage::to_string_(
  self : MediaDrm_LogMessage,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_drm_log_message__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn MediaDrm_LogMessage::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_LogMessage::cast(
  obj : T,
) -> MediaDrm_LogMessage? {
  @JniRuntime.cast(obj.as_jobject())
}

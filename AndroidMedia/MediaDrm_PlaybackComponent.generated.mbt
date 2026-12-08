///|
/// This class contains the Drm session ID and log session ID
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.PlaybackComponent>
/// java: android.media.MediaDrm$PlaybackComponent
pub struct MediaDrm_PlaybackComponent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_PlaybackComponent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_PlaybackComponent with fn from_jobject(
  obj,
) {
  MediaDrm_PlaybackComponent(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_PlaybackComponent with fn static_class_name() {
  Some(b"android/media/MediaDrm$PlaybackComponent")
}

///|
pub impl Eq for MediaDrm_PlaybackComponent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_PlaybackComponent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_PlaybackComponent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_PlaybackComponent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_PlaybackComponent with Eq::{equal, not_equal}

///|
pub extend MediaDrm_PlaybackComponent with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_PlaybackComponent with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_PlaybackComponent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_PlaybackComponent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_PlaybackComponent with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_PlaybackComponent {
  fn as_media_drm_playback_component(Self) -> MediaDrm_PlaybackComponent
}

///|
pub impl IsMediaDrm_PlaybackComponent for MediaDrm_PlaybackComponent with fn as_media_drm_playback_component(
  self,
) {
  self
}

///|
pub extend MediaDrm_PlaybackComponent with IsMediaDrm_PlaybackComponent::{
  as_media_drm_playback_component,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_PlaybackComponent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_PlaybackComponent with @JavaLang.IsObject::{as_object}

///|
let m_media_drm_playback_component__log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$PlaybackComponent", b"getLogSessionId", b"()Landroid/media/metrics/LogSessionId;",
  false,
)

///|
/// Returns the `LogSessionId`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.PlaybackComponent#getLogSessionId()>
pub fn MediaDrm_PlaybackComponent::log_session_id(
  self : MediaDrm_PlaybackComponent,
) -> @AndroidMediaMetrics.LogSessionId raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_drm_playback_component__log_session_id.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidMediaMetrics.LogSessionId::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidMediaMetrics.LogSessionId::from_jobject(obj)
  }
}

///|
pub fn MediaDrm_PlaybackComponent::log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_drm_playback_component__set_log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$PlaybackComponent", b"setLogSessionId", b"(Landroid/media/metrics/LogSessionId;)V",
  false,
)

///|
/// Sets the `LogSessionId`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.PlaybackComponent#setLogSessionId(android.media.metrics.LogSessionId)>
pub fn[T : @AndroidMediaMetrics.IsLogSessionId] MediaDrm_PlaybackComponent::set_log_session_id(
  self : MediaDrm_PlaybackComponent,
  log_session_id : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_media_drm_playback_component__set_log_session_id.invoke_void_obj(
    self.0,
    log_session_id.as_log_session_id().as_jobject(),
  )
}

///|
pub fn MediaDrm_PlaybackComponent::set_log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_PlaybackComponent::cast(
  obj : T,
) -> MediaDrm_PlaybackComponent? {
  @JniRuntime.cast(obj.as_jobject())
}

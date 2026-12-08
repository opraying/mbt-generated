///|
/// Configuration for capturing audio played by other apps.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration>
/// java: android.media.AudioPlaybackCaptureConfiguration
pub struct AudioPlaybackCaptureConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioPlaybackCaptureConfiguration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioPlaybackCaptureConfiguration with fn from_jobject(
  obj,
) {
  AudioPlaybackCaptureConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioPlaybackCaptureConfiguration with fn static_class_name() {
  Some(b"android/media/AudioPlaybackCaptureConfiguration")
}

///|
pub impl Eq for AudioPlaybackCaptureConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioPlaybackCaptureConfiguration with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioPlaybackCaptureConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioPlaybackCaptureConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioPlaybackCaptureConfiguration with Eq::{equal, not_equal}

///|
pub extend AudioPlaybackCaptureConfiguration with Hash::{hash_combine, hash}

///|
pub extend AudioPlaybackCaptureConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioPlaybackCaptureConfiguration with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioPlaybackCaptureConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioPlaybackCaptureConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioPlaybackCaptureConfiguration {
  fn as_audio_playback_capture_configuration(Self) -> AudioPlaybackCaptureConfiguration
}

///|
pub impl IsAudioPlaybackCaptureConfiguration for AudioPlaybackCaptureConfiguration with fn as_audio_playback_capture_configuration(
  self,
) {
  self
}

///|
pub extend AudioPlaybackCaptureConfiguration with IsAudioPlaybackCaptureConfiguration::{
  as_audio_playback_capture_configuration,
}

///|
pub impl @JavaLang.IsObject for AudioPlaybackCaptureConfiguration with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioPlaybackCaptureConfiguration with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_playback_capture_configuration__exclude_uids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration", b"getExcludeUids", b"()[I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration#getExcludeUids()>
pub fn AudioPlaybackCaptureConfiguration::exclude_uids(
  self : AudioPlaybackCaptureConfiguration,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_playback_capture_configuration__exclude_uids.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration::exclude_uids_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_playback_capture_configuration__exclude_usages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration", b"getExcludeUsages", b"()[I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration#getExcludeUsages()>
pub fn AudioPlaybackCaptureConfiguration::exclude_usages(
  self : AudioPlaybackCaptureConfiguration,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_playback_capture_configuration__exclude_usages.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration::exclude_usages_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_playback_capture_configuration__matching_uids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration", b"getMatchingUids", b"()[I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration#getMatchingUids()>
pub fn AudioPlaybackCaptureConfiguration::matching_uids(
  self : AudioPlaybackCaptureConfiguration,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_playback_capture_configuration__matching_uids.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration::matching_uids_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_playback_capture_configuration__matching_usages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration", b"getMatchingUsages", b"()[I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration#getMatchingUsages()>
pub fn AudioPlaybackCaptureConfiguration::matching_usages(
  self : AudioPlaybackCaptureConfiguration,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_playback_capture_configuration__matching_usages.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration::matching_usages_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_playback_capture_configuration__media_projection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration", b"getMediaProjection", b"()Landroid/media/projection/MediaProjection;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration#getMediaProjection()>
pub fn AudioPlaybackCaptureConfiguration::media_projection(
  self : AudioPlaybackCaptureConfiguration,
) -> @AndroidMediaProjection.MediaProjection raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_playback_capture_configuration__media_projection.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidMediaProjection.MediaProjection::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidMediaProjection.MediaProjection::from_jobject(obj)
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration::media_projection_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioPlaybackCaptureConfiguration::cast(
  obj : T,
) -> AudioPlaybackCaptureConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}

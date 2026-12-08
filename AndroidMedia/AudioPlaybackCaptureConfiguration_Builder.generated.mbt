///|
/// Builder for creating `AudioPlaybackCaptureConfiguration` instances.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration.Builder>
/// java: android.media.AudioPlaybackCaptureConfiguration$Builder
pub struct AudioPlaybackCaptureConfiguration_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioPlaybackCaptureConfiguration_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioPlaybackCaptureConfiguration_Builder with fn from_jobject(
  obj,
) {
  AudioPlaybackCaptureConfiguration_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioPlaybackCaptureConfiguration_Builder with fn static_class_name() {
  Some(b"android/media/AudioPlaybackCaptureConfiguration$Builder")
}

///|
pub impl Eq for AudioPlaybackCaptureConfiguration_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AudioPlaybackCaptureConfiguration_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioPlaybackCaptureConfiguration_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioPlaybackCaptureConfiguration_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioPlaybackCaptureConfiguration_Builder with Eq::{equal, not_equal}

///|
pub extend AudioPlaybackCaptureConfiguration_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AudioPlaybackCaptureConfiguration_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AudioPlaybackCaptureConfiguration_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioPlaybackCaptureConfiguration_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioPlaybackCaptureConfiguration_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAudioPlaybackCaptureConfiguration_Builder {
  fn as_audio_playback_capture_configuration_builder(Self) -> AudioPlaybackCaptureConfiguration_Builder
}

///|
pub impl IsAudioPlaybackCaptureConfiguration_Builder for AudioPlaybackCaptureConfiguration_Builder with fn as_audio_playback_capture_configuration_builder(
  self,
) {
  self
}

///|
pub extend AudioPlaybackCaptureConfiguration_Builder with IsAudioPlaybackCaptureConfiguration_Builder::{
  as_audio_playback_capture_configuration_builder,
}

///|
pub impl @JavaLang.IsObject for AudioPlaybackCaptureConfiguration_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioPlaybackCaptureConfiguration_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_playback_capture_configuration_builder__add_matching_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration$Builder", b"addMatchingUid",
  b"(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;", false,
)

///|
/// Only capture audio output by app with the matching `uid`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration.Builder#addMatchingUid(int)>
pub fn AudioPlaybackCaptureConfiguration_Builder::add_matching_uid(
  self : AudioPlaybackCaptureConfiguration_Builder,
  uid : Int32,
) -> AudioPlaybackCaptureConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_playback_capture_configuration_builder__add_matching_uid.invoke_obj_i32(
    self.0,
    uid,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPlaybackCaptureConfiguration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AudioPlaybackCaptureConfiguration_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration_Builder::add_matching_uid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_playback_capture_configuration_builder__add_matching_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration$Builder", b"addMatchingUsage",
  b"(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;", false,
)

///|
/// Only capture audio output with the given `AudioAttributes`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration.Builder#addMatchingUsage(int)>
pub fn AudioPlaybackCaptureConfiguration_Builder::add_matching_usage(
  self : AudioPlaybackCaptureConfiguration_Builder,
  usage : Int32,
) -> AudioPlaybackCaptureConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_playback_capture_configuration_builder__add_matching_usage.invoke_obj_i32(
    self.0,
    usage,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPlaybackCaptureConfiguration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AudioPlaybackCaptureConfiguration_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration_Builder::add_matching_usage_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_playback_capture_configuration_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration$Builder", b"build", b"()Landroid/media/AudioPlaybackCaptureConfiguration;",
  false,
)

///|
/// Builds the configuration instance.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration.Builder#build()>
pub fn AudioPlaybackCaptureConfiguration_Builder::build(
  self : AudioPlaybackCaptureConfiguration_Builder,
) -> AudioPlaybackCaptureConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_playback_capture_configuration_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPlaybackCaptureConfiguration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioPlaybackCaptureConfiguration::from_jobject(obj)
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_playback_capture_configuration_builder__exclude_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration$Builder", b"excludeUid", b"(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;",
  false,
)

///|
/// Only capture audio output by apps that do not have the matching `uid`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration.Builder#excludeUid(int)>
pub fn AudioPlaybackCaptureConfiguration_Builder::exclude_uid(
  self : AudioPlaybackCaptureConfiguration_Builder,
  uid : Int32,
) -> AudioPlaybackCaptureConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_playback_capture_configuration_builder__exclude_uid.invoke_obj_i32(
    self.0,
    uid,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPlaybackCaptureConfiguration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AudioPlaybackCaptureConfiguration_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration_Builder::exclude_uid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_playback_capture_configuration_builder__exclude_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration$Builder", b"excludeUsage", b"(I)Landroid/media/AudioPlaybackCaptureConfiguration$Builder;",
  false,
)

///|
/// Only capture audio output that does not match the given `AudioAttributes`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration.Builder#excludeUsage(int)>
pub fn AudioPlaybackCaptureConfiguration_Builder::exclude_usage(
  self : AudioPlaybackCaptureConfiguration_Builder,
  usage : Int32,
) -> AudioPlaybackCaptureConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_playback_capture_configuration_builder__exclude_usage.invoke_obj_i32(
    self.0,
    usage,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioPlaybackCaptureConfiguration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AudioPlaybackCaptureConfiguration_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration_Builder::exclude_usage_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_playback_capture_configuration_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackCaptureConfiguration$Builder", b"<init>", b"(Landroid/media/projection/MediaProjection;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackCaptureConfiguration.Builder#Builder(android.media.projection.MediaProjection)>
pub fn[T : @AndroidMediaProjection.IsMediaProjection] AudioPlaybackCaptureConfiguration_Builder::new(
  projection : T,
) -> AudioPlaybackCaptureConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_audio_playback_capture_configuration_builder__new.invoke_new_obj(
    projection.as_media_projection().as_jobject(),
  )
  match made {
    Some(obj) => AudioPlaybackCaptureConfiguration_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioPlaybackCaptureConfiguration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn AudioPlaybackCaptureConfiguration_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioPlaybackCaptureConfiguration_Builder::cast(
  obj : T,
) -> AudioPlaybackCaptureConfiguration_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

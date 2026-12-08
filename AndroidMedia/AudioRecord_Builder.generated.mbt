///|
/// Builder class for `AudioRecord` objects.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.Builder>
/// java: android.media.AudioRecord$Builder
pub struct AudioRecord_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioRecord_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioRecord_Builder with fn from_jobject(
  obj,
) {
  AudioRecord_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioRecord_Builder with fn static_class_name() {
  Some(b"android/media/AudioRecord$Builder")
}

///|
pub impl Eq for AudioRecord_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioRecord_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioRecord_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioRecord_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioRecord_Builder with Eq::{equal, not_equal}

///|
pub extend AudioRecord_Builder with Hash::{hash_combine, hash}

///|
pub extend AudioRecord_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioRecord_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioRecord_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioRecord_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioRecord_Builder {
  fn as_audio_record_builder(Self) -> AudioRecord_Builder
}

///|
pub impl IsAudioRecord_Builder for AudioRecord_Builder with fn as_audio_record_builder(
  self,
) {
  self
}

///|
pub extend AudioRecord_Builder with IsAudioRecord_Builder::{
  as_audio_record_builder,
}

///|
pub impl @JavaLang.IsObject for AudioRecord_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioRecord_Builder with @JavaLang.IsObject::{as_object}

///|
let m_audio_record_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$Builder", b"build", b"()Landroid/media/AudioRecord;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.Builder#build()>
pub fn AudioRecord_Builder::build(self : AudioRecord_Builder) -> AudioRecord? {
  let value = m_audio_record_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioRecord::from_jobject(obj))
  }
}

///|
let m_audio_record_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs a new Builder with the default values as described above.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.Builder#Builder()>
pub fn AudioRecord_Builder::new() -> AudioRecord_Builder {
  let made = m_audio_record_builder__new.invoke_new_0()
  match made {
    Some(obj) => AudioRecord_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioRecord_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_record_builder__set_audio_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$Builder", b"setAudioFormat", b"(Landroid/media/AudioFormat;)Landroid/media/AudioRecord$Builder;",
  false,
)

///|
/// Sets the format of the audio data to be captured.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.Builder#setAudioFormat(android.media.AudioFormat)>
pub fn[T : IsAudioFormat] AudioRecord_Builder::set_audio_format(
  self : AudioRecord_Builder,
  format : T,
) -> AudioRecord_Builder {
  let value = m_audio_record_builder__set_audio_format.invoke_obj_obj(
    self.0,
    format.as_audio_format().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioRecord_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioRecord_Builder::from_jobject(obj)
  }
}

///|
let m_audio_record_builder__set_audio_playback_capture_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$Builder", b"setAudioPlaybackCaptureConfig", b"(Landroid/media/AudioPlaybackCaptureConfiguration;)Landroid/media/AudioRecord$Builder;",
  false,
)

///|
/// Sets the `AudioRecord` to record audio played by other apps.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.Builder#setAudioPlaybackCaptureConfig(android.media.AudioPlaybackCaptureConfiguration)>
pub fn[T : IsAudioPlaybackCaptureConfiguration] AudioRecord_Builder::set_audio_playback_capture_config(
  self : AudioRecord_Builder,
  config : T,
) -> AudioRecord_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_record_builder__set_audio_playback_capture_config.invoke_obj_obj(
    self.0,
    config.as_audio_playback_capture_configuration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioRecord_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioRecord_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioRecord_Builder::set_audio_playback_capture_config_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_record_builder__set_audio_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$Builder", b"setAudioSource", b"(I)Landroid/media/AudioRecord$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.Builder#setAudioSource(int)>
pub fn AudioRecord_Builder::set_audio_source(
  self : AudioRecord_Builder,
  source : Int32,
) -> AudioRecord_Builder {
  let value = m_audio_record_builder__set_audio_source.invoke_obj_i32(
    self.0,
    source,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioRecord_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioRecord_Builder::from_jobject(obj)
  }
}

///|
let m_audio_record_builder__set_buffer_size_in_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$Builder", b"setBufferSizeInBytes", b"(I)Landroid/media/AudioRecord$Builder;",
  false,
)

///|
/// Sets the total size (in bytes) of the buffer where audio data is written during the recording.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.Builder#setBufferSizeInBytes(int)>
pub fn AudioRecord_Builder::set_buffer_size_in_bytes(
  self : AudioRecord_Builder,
  buffer_size_in_bytes : Int32,
) -> AudioRecord_Builder {
  let value = m_audio_record_builder__set_buffer_size_in_bytes.invoke_obj_i32(
    self.0,
    buffer_size_in_bytes,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioRecord_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioRecord_Builder::from_jobject(obj)
  }
}

///|
let m_audio_record_builder__set_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$Builder", b"setContext", b"(Landroid/content/Context;)Landroid/media/AudioRecord$Builder;",
  false,
)

///|
/// Sets the context the record belongs to.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.Builder#setContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AudioRecord_Builder::set_context(
  self : AudioRecord_Builder,
  context : T,
) -> AudioRecord_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_record_builder__set_context.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioRecord_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioRecord_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioRecord_Builder::set_context_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_record_builder__set_privacy_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$Builder", b"setPrivacySensitive", b"(Z)Landroid/media/AudioRecord$Builder;",
  false,
)

///|
/// Indicates that this capture request is privacy sensitive and that any concurrent capture is not permitted.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.Builder#setPrivacySensitive(boolean)>
pub fn AudioRecord_Builder::set_privacy_sensitive(
  self : AudioRecord_Builder,
  privacy_sensitive : Bool,
) -> AudioRecord_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_audio_record_builder__set_privacy_sensitive.borrow_args(1)
  args.set_bool(0, privacy_sensitive)
  let value = m_audio_record_builder__set_privacy_sensitive.invoke_obj(
    self.0,
    args,
  )
  m_audio_record_builder__set_privacy_sensitive.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioRecord_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioRecord_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioRecord_Builder::set_privacy_sensitive_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioRecord_Builder::cast(
  obj : T,
) -> AudioRecord_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Builder class for `AudioAttributes` objects.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder>
/// java: android.media.AudioAttributes$Builder
pub struct AudioAttributes_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioAttributes_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioAttributes_Builder with fn from_jobject(
  obj,
) {
  AudioAttributes_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioAttributes_Builder with fn static_class_name() {
  Some(b"android/media/AudioAttributes$Builder")
}

///|
pub impl Eq for AudioAttributes_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioAttributes_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioAttributes_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioAttributes_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioAttributes_Builder with Eq::{equal, not_equal}

///|
pub extend AudioAttributes_Builder with Hash::{hash_combine, hash}

///|
pub extend AudioAttributes_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioAttributes_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioAttributes_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioAttributes_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioAttributes_Builder {
  fn as_audio_attributes_builder(Self) -> AudioAttributes_Builder
}

///|
pub impl IsAudioAttributes_Builder for AudioAttributes_Builder with fn as_audio_attributes_builder(
  self,
) {
  self
}

///|
pub extend AudioAttributes_Builder with IsAudioAttributes_Builder::{
  as_audio_attributes_builder,
}

///|
pub impl @JavaLang.IsObject for AudioAttributes_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioAttributes_Builder with @JavaLang.IsObject::{as_object}

///|
let m_audio_attributes_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"build", b"()Landroid/media/AudioAttributes;",
  false,
)

///|
/// Combines all of the attributes that have been set and return a new `AudioAttributes` object.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#build()>
pub fn AudioAttributes_Builder::build(
  self : AudioAttributes_Builder,
) -> AudioAttributes? {
  let value = m_audio_attributes_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioAttributes::from_jobject(obj))
  }
}

///|
let m_audio_attributes_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs a new Builder with the defaults.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#Builder()>
pub fn AudioAttributes_Builder::new() -> AudioAttributes_Builder {
  let made = m_audio_attributes_builder__new.invoke_new_0()
  match made {
    Some(obj) => AudioAttributes_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_attributes_builder__new_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"<init>", b"(Landroid/media/AudioAttributes;)V",
  false,
)

///|
/// Constructs a new Builder from a given AudioAttributes
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#Builder(android.media.AudioAttributes)>
pub fn[T : IsAudioAttributes] AudioAttributes_Builder::new_audio_attributes(
  aa : T,
) -> AudioAttributes_Builder {
  let made = m_audio_attributes_builder__new_audio_attributes.invoke_new_obj(
    aa.as_audio_attributes().as_jobject(),
  )
  match made {
    Some(obj) => AudioAttributes_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_attributes_builder__set_allowed_capture_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"setAllowedCapturePolicy", b"(I)Landroid/media/AudioAttributes$Builder;",
  false,
)

///|
/// Specifies whether the audio may or may not be captured by other apps or the system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#setAllowedCapturePolicy(int)>
pub fn AudioAttributes_Builder::set_allowed_capture_policy(
  self : AudioAttributes_Builder,
  capture_policy : Int32,
) -> AudioAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_attributes_builder__set_allowed_capture_policy.invoke_obj_i32(
    self.0,
    capture_policy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioAttributes_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioAttributes_Builder::set_allowed_capture_policy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_attributes_builder__set_content_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"setContentType", b"(I)Landroid/media/AudioAttributes$Builder;",
  false,
)

///|
/// Sets the attribute describing the content type of the audio signal, such as speech, or music.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#setContentType(int)>
pub fn AudioAttributes_Builder::set_content_type(
  self : AudioAttributes_Builder,
  content_type : Int32,
) -> AudioAttributes_Builder {
  let value = m_audio_attributes_builder__set_content_type.invoke_obj_i32(
    self.0,
    content_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioAttributes_Builder::from_jobject(obj)
  }
}

///|
let m_audio_attributes_builder__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"setFlags", b"(I)Landroid/media/AudioAttributes$Builder;",
  false,
)

///|
/// Sets the combination of flags.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#setFlags(int)>
pub fn AudioAttributes_Builder::set_flags(
  self : AudioAttributes_Builder,
  flags : Int32,
) -> AudioAttributes_Builder {
  let value = m_audio_attributes_builder__set_flags.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioAttributes_Builder::from_jobject(obj)
  }
}

///|
let m_audio_attributes_builder__set_haptic_channels_muted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"setHapticChannelsMuted", b"(Z)Landroid/media/AudioAttributes$Builder;",
  false,
)

///|
/// Specifying if haptic should be muted or not when playing audio-haptic coupled data.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#setHapticChannelsMuted(boolean)>
pub fn AudioAttributes_Builder::set_haptic_channels_muted(
  self : AudioAttributes_Builder,
  muted : Bool,
) -> AudioAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_audio_attributes_builder__set_haptic_channels_muted.borrow_args(
    1,
  )
  args.set_bool(0, muted)
  let value = m_audio_attributes_builder__set_haptic_channels_muted.invoke_obj(
    self.0,
    args,
  )
  m_audio_attributes_builder__set_haptic_channels_muted.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioAttributes_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioAttributes_Builder::set_haptic_channels_muted_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_attributes_builder__set_is_content_spatialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"setIsContentSpatialized", b"(Z)Landroid/media/AudioAttributes$Builder;",
  false,
)

///|
/// Specifies whether the content has already been processed for spatialization.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#setIsContentSpatialized(boolean)>
pub fn AudioAttributes_Builder::set_is_content_spatialized(
  self : AudioAttributes_Builder,
  is_spatialized : Bool,
) -> AudioAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let args = m_audio_attributes_builder__set_is_content_spatialized.borrow_args(
    1,
  )
  args.set_bool(0, is_spatialized)
  let value = m_audio_attributes_builder__set_is_content_spatialized.invoke_obj(
    self.0,
    args,
  )
  m_audio_attributes_builder__set_is_content_spatialized.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioAttributes_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioAttributes_Builder::set_is_content_spatialized_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_audio_attributes_builder__set_legacy_stream_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"setLegacyStreamType", b"(I)Landroid/media/AudioAttributes$Builder;",
  false,
)

///|
/// Sets attributes as inferred from the legacy stream types.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#setLegacyStreamType(int)>
pub fn AudioAttributes_Builder::set_legacy_stream_type(
  self : AudioAttributes_Builder,
  stream_type : Int32,
) -> AudioAttributes_Builder {
  let value = m_audio_attributes_builder__set_legacy_stream_type.invoke_obj_i32(
    self.0,
    stream_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioAttributes_Builder::from_jobject(obj)
  }
}

///|
let m_audio_attributes_builder__set_spatialization_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"setSpatializationBehavior", b"(I)Landroid/media/AudioAttributes$Builder;",
  false,
)

///|
/// Sets the behavior affecting whether spatialization will be used.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#setSpatializationBehavior(int)>
pub fn AudioAttributes_Builder::set_spatialization_behavior(
  self : AudioAttributes_Builder,
  sb : Int32,
) -> AudioAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_audio_attributes_builder__set_spatialization_behavior.invoke_obj_i32(
    self.0,
    sb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioAttributes_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioAttributes_Builder::set_spatialization_behavior_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_audio_attributes_builder__set_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioAttributes$Builder", b"setUsage", b"(I)Landroid/media/AudioAttributes$Builder;",
  false,
)

///|
/// Sets the attribute describing what is the intended use of the audio signal, such as alarm or ringtone.
/// Docs: <https://developer.android.com/reference/android/media/AudioAttributes.Builder#setUsage(int)>
pub fn AudioAttributes_Builder::set_usage(
  self : AudioAttributes_Builder,
  usage : Int32,
) -> AudioAttributes_Builder {
  let value = m_audio_attributes_builder__set_usage.invoke_obj_i32(
    self.0,
    usage,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioAttributes_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioAttributes_Builder::cast(
  obj : T,
) -> AudioAttributes_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

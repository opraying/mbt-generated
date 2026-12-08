///|
/// Builder class for `AudioMixerAttributes` objects.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes.Builder>
/// java: android.media.AudioMixerAttributes$Builder
pub struct AudioMixerAttributes_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioMixerAttributes_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioMixerAttributes_Builder with fn from_jobject(
  obj,
) {
  AudioMixerAttributes_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioMixerAttributes_Builder with fn static_class_name() {
  Some(b"android/media/AudioMixerAttributes$Builder")
}

///|
pub impl Eq for AudioMixerAttributes_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioMixerAttributes_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioMixerAttributes_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioMixerAttributes_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioMixerAttributes_Builder with Eq::{equal, not_equal}

///|
pub extend AudioMixerAttributes_Builder with Hash::{hash_combine, hash}

///|
pub extend AudioMixerAttributes_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioMixerAttributes_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioMixerAttributes_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioMixerAttributes_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioMixerAttributes_Builder {
  fn as_audio_mixer_attributes_builder(Self) -> AudioMixerAttributes_Builder
}

///|
pub impl IsAudioMixerAttributes_Builder for AudioMixerAttributes_Builder with fn as_audio_mixer_attributes_builder(
  self,
) {
  self
}

///|
pub extend AudioMixerAttributes_Builder with IsAudioMixerAttributes_Builder::{
  as_audio_mixer_attributes_builder,
}

///|
pub impl @JavaLang.IsObject for AudioMixerAttributes_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioMixerAttributes_Builder with @JavaLang.IsObject::{as_object}

///|
let m_audio_mixer_attributes_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMixerAttributes$Builder", b"build", b"()Landroid/media/AudioMixerAttributes;",
  false,
)

///|
/// Combines all attributes that have been set and returns a new `AudioMixerAttributes` object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes.Builder#build()>
pub fn AudioMixerAttributes_Builder::build(
  self : AudioMixerAttributes_Builder,
) -> AudioMixerAttributes raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_mixer_attributes_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioMixerAttributes::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMixerAttributes::from_jobject(obj)
  }
}

///|
pub fn AudioMixerAttributes_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_mixer_attributes_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMixerAttributes$Builder", b"<init>", b"(Landroid/media/AudioFormat;)V",
  false,
)

///|
/// Constructs a new Builder with the defaults.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes.Builder#Builder(android.media.AudioFormat)>
pub fn[T : IsAudioFormat] AudioMixerAttributes_Builder::new(
  format : T,
) -> AudioMixerAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_audio_mixer_attributes_builder__new.invoke_new_obj(
    format.as_audio_format().as_jobject(),
  )
  match made {
    Some(obj) => AudioMixerAttributes_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioMixerAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AudioMixerAttributes_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_mixer_attributes_builder__set_mixer_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioMixerAttributes$Builder", b"setMixerBehavior", b"(I)Landroid/media/AudioMixerAttributes$Builder;",
  false,
)

///|
/// Sets the mixer behavior for the audio mixer
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioMixerAttributes.Builder#setMixerBehavior(int)>
pub fn AudioMixerAttributes_Builder::set_mixer_behavior(
  self : AudioMixerAttributes_Builder,
  mixer_behavior : Int32,
) -> AudioMixerAttributes_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_mixer_attributes_builder__set_mixer_behavior.invoke_obj_i32(
    self.0,
    mixer_behavior,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioMixerAttributes_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioMixerAttributes_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioMixerAttributes_Builder::set_mixer_behavior_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioMixerAttributes_Builder::cast(
  obj : T,
) -> AudioMixerAttributes_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

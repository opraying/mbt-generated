///|
/// java: android.media.audiofx.AudioEffect$Descriptor
/// shell: name only
pub struct AudioEffect_Descriptor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioEffect_Descriptor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioEffect_Descriptor with fn from_jobject(
  obj,
) {
  AudioEffect_Descriptor(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioEffect_Descriptor with fn static_class_name() {
  Some(b"android/media/audiofx/AudioEffect$Descriptor")
}

///|
pub impl Eq for AudioEffect_Descriptor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioEffect_Descriptor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioEffect_Descriptor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioEffect_Descriptor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioEffect_Descriptor with Eq::{equal, not_equal}

///|
pub extend AudioEffect_Descriptor with Hash::{hash_combine, hash}

///|
pub extend AudioEffect_Descriptor with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioEffect_Descriptor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioEffect_Descriptor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioEffect_Descriptor with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioEffect_Descriptor {
  fn as_audio_effect_descriptor(Self) -> AudioEffect_Descriptor
}

///|
pub impl IsAudioEffect_Descriptor for AudioEffect_Descriptor with fn as_audio_effect_descriptor(
  self,
) {
  self
}

///|
pub extend AudioEffect_Descriptor with IsAudioEffect_Descriptor::{
  as_audio_effect_descriptor,
}

///|
/// Ringtone provides a quick method for playing a ringtone, notification, or other similar types of sounds.
/// Docs: <https://developer.android.com/reference/android/media/Ringtone>
/// java: android.media.Ringtone
pub struct Ringtone(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Ringtone with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Ringtone with fn from_jobject(obj) {
  Ringtone(obj)
}

///|
pub impl @JniRuntime.JavaObject for Ringtone with fn static_class_name() {
  Some(b"android/media/Ringtone")
}

///|
pub impl Eq for Ringtone with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Ringtone with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Ringtone with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Ringtone with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Ringtone with Eq::{equal, not_equal}

///|
pub extend Ringtone with Hash::{hash_combine, hash}

///|
pub extend Ringtone with Show::{output, to_string}

///|
pub impl @debug.Debug for Ringtone with fn to_repr(self) {
  @debug.Repr::opaque_("Ringtone", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Ringtone with @debug.Debug::{to_repr}

///|
pub(open) trait IsRingtone {
  fn as_ringtone(Self) -> Ringtone
}

///|
pub impl IsRingtone for Ringtone with fn as_ringtone(self) {
  self
}

///|
pub extend Ringtone with IsRingtone::{as_ringtone}

///|
pub impl @JavaLang.IsObject for Ringtone with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Ringtone with @JavaLang.IsObject::{as_object}

///|
let m_ringtone__audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"getAudioAttributes", b"()Landroid/media/AudioAttributes;",
  false,
)

///|
/// Returns the `AudioAttributes` used by this object.
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#getAudioAttributes()>
pub fn Ringtone::audio_attributes(self : Ringtone) -> AudioAttributes? {
  let value = m_ringtone__audio_attributes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioAttributes::from_jobject(obj))
  }
}

///|
let m_ringtone__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#finalize()>
pub fn Ringtone::finalize(self : Ringtone) -> Unit {
  m_ringtone__finalize.invoke_void_0(self.0)
}

///|
let m_ringtone__get_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"getTitle", b"(Landroid/content/Context;)Ljava/lang/String;",
  false,
)

///|
/// Returns a human-presentable title for ringtone.
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#getTitle(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Ringtone::get_title(
  self : Ringtone,
  context : T,
) -> String? {
  let value = m_ringtone__get_title.invoke_string_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_ringtone__is_haptic_generator_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"isHapticGeneratorEnabled", b"()Z", false,
)

///|
/// Return whether the `android.media.audiofx.HapticGenerator` effect is enabled or not.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#isHapticGeneratorEnabled()>
pub fn Ringtone::is_haptic_generator_enabled(
  self : Ringtone,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_ringtone__is_haptic_generator_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn Ringtone::is_haptic_generator_enabled_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_ringtone__is_looping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"isLooping", b"()Z", false,
)

///|
/// Returns whether the looping mode was enabled on this player.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#isLooping()>
pub fn Ringtone::is_looping(self : Ringtone) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ringtone__is_looping.invoke_bool_0(self.0)
  value
}

///|
pub fn Ringtone::is_looping_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ringtone__is_playing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"isPlaying", b"()Z", false,
)

///|
/// Whether this ringtone is currently playing.
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#isPlaying()>
pub fn Ringtone::is_playing(self : Ringtone) -> Bool {
  let value = m_ringtone__is_playing.invoke_bool_0(self.0)
  value
}

///|
let m_ringtone__play : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"play", b"()V", false,
)

///|
/// Plays the ringtone.
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#play()>
pub fn Ringtone::play(self : Ringtone) -> Unit {
  m_ringtone__play.invoke_void_0(self.0)
}

///|
let m_ringtone__set_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"setAudioAttributes", b"(Landroid/media/AudioAttributes;)V",
  false,
)

///|
/// Sets the `AudioAttributes` for this ringtone.
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#setAudioAttributes(android.media.AudioAttributes)>
pub fn[T : IsAudioAttributes] Ringtone::set_audio_attributes(
  self : Ringtone,
  attributes : T,
) -> Unit {
  m_ringtone__set_audio_attributes.invoke_void_obj(
    self.0,
    attributes.as_audio_attributes().as_jobject(),
  )
}

///|
let m_ringtone__set_haptic_generator_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"setHapticGeneratorEnabled", b"(Z)Z", false,
)

///|
/// Enable or disable the `android.media.audiofx.HapticGenerator` effect.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#setHapticGeneratorEnabled(boolean)>
pub fn Ringtone::set_haptic_generator_enabled(
  self : Ringtone,
  enabled : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_ringtone__set_haptic_generator_enabled.borrow_args(1)
  args.set_bool(0, enabled)
  let value = m_ringtone__set_haptic_generator_enabled.invoke_bool(self.0, args)
  m_ringtone__set_haptic_generator_enabled.release_args()
  value
}

///|
pub fn Ringtone::set_haptic_generator_enabled_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_ringtone__set_looping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"setLooping", b"(Z)V", false,
)

///|
/// Sets the player to be looping or non-looping.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#setLooping(boolean)>
pub fn Ringtone::set_looping(
  self : Ringtone,
  looping : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ringtone__set_looping.invoke_void_bool(self.0, looping)
}

///|
pub fn Ringtone::set_looping_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ringtone__set_stream_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"setStreamType", b"(I)V", false,
)

///|
/// Sets the stream type where this ringtone will be played.
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#setStreamType(int)>
pub fn Ringtone::set_stream_type(self : Ringtone, stream_type : Int32) -> Unit {
  m_ringtone__set_stream_type.invoke_void_i32(self.0, stream_type)
}

///|
let m_ringtone__set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"setVolume", b"(F)V", false,
)

///|
/// Sets the volume on this player.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#setVolume(float)>
pub fn Ringtone::set_volume(
  self : Ringtone,
  volume : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ringtone__set_volume.invoke_void_f32(self.0, volume)
}

///|
pub fn Ringtone::set_volume_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ringtone__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"stop", b"()V", false,
)

///|
/// Stops a playing ringtone.
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#stop()>
pub fn Ringtone::stop(self : Ringtone) -> Unit {
  m_ringtone__stop.invoke_void_0(self.0)
}

///|
let m_ringtone__stream_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"getStreamType", b"()I", false,
)

///|
/// Gets the stream type where this ringtone will be played.
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#getStreamType()>
pub fn Ringtone::stream_type(self : Ringtone) -> Int32 {
  let value = m_ringtone__stream_type.invoke_i32_0(self.0)
  value
}

///|
let m_ringtone__volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Ringtone", b"getVolume", b"()F", false,
)

///|
/// Returns the volume scalar set on this player.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Ringtone#getVolume()>
pub fn Ringtone::volume(self : Ringtone) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ringtone__volume.invoke_f32_0(self.0)
  value
}

///|
pub fn Ringtone::volume_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] Ringtone::cast(obj : T) -> Ringtone? {
  @JniRuntime.cast(obj.as_jobject())
}

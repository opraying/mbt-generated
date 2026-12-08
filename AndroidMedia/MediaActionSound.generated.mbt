///|
/// A class for producing sounds that match those produced by various actions taken by the media and camera APIs.
/// Docs: <https://developer.android.com/reference/android/media/MediaActionSound>
/// java: android.media.MediaActionSound
pub struct MediaActionSound(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaActionSound with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaActionSound with fn from_jobject(obj) {
  MediaActionSound(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaActionSound with fn static_class_name() {
  Some(b"android/media/MediaActionSound")
}

///|
pub impl Eq for MediaActionSound with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaActionSound with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaActionSound with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaActionSound with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaActionSound with Eq::{equal, not_equal}

///|
pub extend MediaActionSound with Hash::{hash_combine, hash}

///|
pub extend MediaActionSound with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaActionSound with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaActionSound",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaActionSound with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaActionSound {
  fn as_media_action_sound(Self) -> MediaActionSound
}

///|
pub impl IsMediaActionSound for MediaActionSound with fn as_media_action_sound(
  self,
) {
  self
}

///|
pub extend MediaActionSound with IsMediaActionSound::{as_media_action_sound}

///|
pub impl @JavaLang.IsObject for MediaActionSound with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaActionSound with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaActionSound#FOCUS_COMPLETE>
pub const MediaActionSound_FOCUS_COMPLETE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaActionSound#SHUTTER_CLICK>
pub const MediaActionSound_SHUTTER_CLICK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaActionSound#START_VIDEO_RECORDING>
pub const MediaActionSound_START_VIDEO_RECORDING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaActionSound#STOP_VIDEO_RECORDING>
pub const MediaActionSound_STOP_VIDEO_RECORDING : Int32 = 3

///|
let m_media_action_sound__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaActionSound", b"load", b"(I)V", false,
)

///|
/// Preload a predefined platform sound to minimize latency when the sound is played later by `#play`.
/// Docs: <https://developer.android.com/reference/android/media/MediaActionSound#load(int)>
pub fn MediaActionSound::load(
  self : MediaActionSound,
  sound_name : Int32,
) -> Unit {
  m_media_action_sound__load.invoke_void_i32(self.0, sound_name)
}

///|
let m_media_action_sound__must_play_shutter_sound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaActionSound", b"mustPlayShutterSound", b"()Z", true,
)

///|
/// Returns true if the application must play the shutter sound in accordance to certain regional restrictions.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaActionSound#mustPlayShutterSound()>
pub fn MediaActionSound::must_play_shutter_sound() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_media_action_sound__must_play_shutter_sound.invoke_static_bool_0()
  value
}

///|
pub fn MediaActionSound::must_play_shutter_sound_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_media_action_sound__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaActionSound", b"<init>", b"()V", false,
)

///|
/// Construct a new MediaActionSound instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaActionSound#MediaActionSound()>
pub fn MediaActionSound::new() -> MediaActionSound {
  let made = m_media_action_sound__new.invoke_new_0()
  match made {
    Some(obj) => MediaActionSound::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaActionSound::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_action_sound__play : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaActionSound", b"play", b"(I)V", false,
)

///|
/// Play one of the predefined platform sounds for media actions.
/// Docs: <https://developer.android.com/reference/android/media/MediaActionSound#play(int)>
pub fn MediaActionSound::play(
  self : MediaActionSound,
  sound_name : Int32,
) -> Unit {
  m_media_action_sound__play.invoke_void_i32(self.0, sound_name)
}

///|
let m_media_action_sound__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaActionSound", b"release", b"()V", false,
)

///|
/// Free up all audio resources used by this MediaActionSound instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaActionSound#release()>
pub fn MediaActionSound::release(self : MediaActionSound) -> Unit {
  m_media_action_sound__release.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaActionSound::cast(
  obj : T,
) -> MediaActionSound? {
  @JniRuntime.cast(obj.as_jobject())
}

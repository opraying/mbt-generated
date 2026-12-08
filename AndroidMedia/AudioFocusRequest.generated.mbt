///|
/// A class to encapsulate information about an audio focus request.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest>
/// java: android.media.AudioFocusRequest
pub struct AudioFocusRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioFocusRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioFocusRequest with fn from_jobject(obj) {
  AudioFocusRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioFocusRequest with fn static_class_name() {
  Some(b"android/media/AudioFocusRequest")
}

///|
pub impl Eq for AudioFocusRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioFocusRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioFocusRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioFocusRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioFocusRequest with Eq::{equal, not_equal}

///|
pub extend AudioFocusRequest with Hash::{hash_combine, hash}

///|
pub extend AudioFocusRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioFocusRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioFocusRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioFocusRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioFocusRequest {
  fn as_audio_focus_request(Self) -> AudioFocusRequest
}

///|
pub impl IsAudioFocusRequest for AudioFocusRequest with fn as_audio_focus_request(
  self,
) {
  self
}

///|
pub extend AudioFocusRequest with IsAudioFocusRequest::{as_audio_focus_request}

///|
pub impl @JavaLang.IsObject for AudioFocusRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioFocusRequest with @JavaLang.IsObject::{as_object}

///|
let m_audio_focus_request__accepts_delayed_focus_gain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest", b"acceptsDelayedFocusGain", b"()Z", false,
)

///|
/// Returns whether the application that would use this `AudioFocusRequest` supports a focus gain granted after a temporary request failure.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest#acceptsDelayedFocusGain()>
pub fn AudioFocusRequest::accepts_delayed_focus_gain(
  self : AudioFocusRequest,
) -> Bool {
  let value = m_audio_focus_request__accepts_delayed_focus_gain.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_audio_focus_request__audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest", b"getAudioAttributes", b"()Landroid/media/AudioAttributes;",
  false,
)

///|
/// Returns the `AudioAttributes` set for this `AudioFocusRequest`, or the default attributes if none were set.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest#getAudioAttributes()>
pub fn AudioFocusRequest::audio_attributes(
  self : AudioFocusRequest,
) -> AudioAttributes {
  let value = m_audio_focus_request__audio_attributes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioAttributes::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioAttributes::from_jobject(obj)
  }
}

///|
let m_audio_focus_request__focus_gain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest", b"getFocusGain", b"()I", false,
)

///|
/// Returns the type of audio focus request configured for this `AudioFocusRequest`.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest#getFocusGain()>
pub fn AudioFocusRequest::focus_gain(self : AudioFocusRequest) -> Int32 {
  let value = m_audio_focus_request__focus_gain.invoke_i32_0(self.0)
  value
}

///|
let m_audio_focus_request__will_pause_when_ducked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest", b"willPauseWhenDucked", b"()Z", false,
)

///|
/// Returns whether the application that would use this `AudioFocusRequest` would pause when it is requested to duck.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest#willPauseWhenDucked()>
pub fn AudioFocusRequest::will_pause_when_ducked(
  self : AudioFocusRequest,
) -> Bool {
  let value = m_audio_focus_request__will_pause_when_ducked.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioFocusRequest::cast(
  obj : T,
) -> AudioFocusRequest? {
  @JniRuntime.cast(obj.as_jobject())
}

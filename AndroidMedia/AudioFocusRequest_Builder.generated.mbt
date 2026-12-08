///|
/// Builder class for `AudioFocusRequest` objects.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder>
/// java: android.media.AudioFocusRequest$Builder
pub struct AudioFocusRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioFocusRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioFocusRequest_Builder with fn from_jobject(
  obj,
) {
  AudioFocusRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioFocusRequest_Builder with fn static_class_name() {
  Some(b"android/media/AudioFocusRequest$Builder")
}

///|
pub impl Eq for AudioFocusRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioFocusRequest_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioFocusRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioFocusRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioFocusRequest_Builder with Eq::{equal, not_equal}

///|
pub extend AudioFocusRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend AudioFocusRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioFocusRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioFocusRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioFocusRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioFocusRequest_Builder {
  fn as_audio_focus_request_builder(Self) -> AudioFocusRequest_Builder
}

///|
pub impl IsAudioFocusRequest_Builder for AudioFocusRequest_Builder with fn as_audio_focus_request_builder(
  self,
) {
  self
}

///|
pub extend AudioFocusRequest_Builder with IsAudioFocusRequest_Builder::{
  as_audio_focus_request_builder,
}

///|
pub impl @JavaLang.IsObject for AudioFocusRequest_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioFocusRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_audio_focus_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest$Builder", b"build", b"()Landroid/media/AudioFocusRequest;",
  false,
)

///|
/// Builds a new `AudioFocusRequest` instance combining all the information gathered by this `Builder`'s configuration methods.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder#build()>
pub fn AudioFocusRequest_Builder::build(
  self : AudioFocusRequest_Builder,
) -> AudioFocusRequest? {
  let value = m_audio_focus_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioFocusRequest::from_jobject(obj))
  }
}

///|
let m_audio_focus_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest$Builder", b"<init>", b"(Landroid/media/AudioFocusRequest;)V",
  false,
)

///|
/// Constructs a new `Builder` with all the properties of the `AudioFocusRequest` passed as parameter.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder#Builder(android.media.AudioFocusRequest)>
pub fn[T : IsAudioFocusRequest] AudioFocusRequest_Builder::new(
  request_to_copy : T,
) -> AudioFocusRequest_Builder {
  let made = m_audio_focus_request_builder__new.invoke_new_obj(
    request_to_copy.as_audio_focus_request().as_jobject(),
  )
  match made {
    Some(obj) => AudioFocusRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioFocusRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_focus_request_builder__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest$Builder", b"<init>", b"(I)V", false,
)

///|
/// Constructs a new `Builder`, and specifies how audio focus will be requested.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder#Builder(int)>
pub fn AudioFocusRequest_Builder::new_int(
  focus_gain : Int32,
) -> AudioFocusRequest_Builder {
  let made = m_audio_focus_request_builder__new_int.invoke_new_i32(focus_gain)
  match made {
    Some(obj) => AudioFocusRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioFocusRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_focus_request_builder__set_accepts_delayed_focus_gain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest$Builder", b"setAcceptsDelayedFocusGain", b"(Z)Landroid/media/AudioFocusRequest$Builder;",
  false,
)

///|
/// Marks this focus request as compatible with delayed focus.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder#setAcceptsDelayedFocusGain(boolean)>
pub fn AudioFocusRequest_Builder::set_accepts_delayed_focus_gain(
  self : AudioFocusRequest_Builder,
  accepts_delayed_focus_gain : Bool,
) -> AudioFocusRequest_Builder {
  let args = m_audio_focus_request_builder__set_accepts_delayed_focus_gain.borrow_args(
    1,
  )
  args.set_bool(0, accepts_delayed_focus_gain)
  let value = m_audio_focus_request_builder__set_accepts_delayed_focus_gain.invoke_obj(
    self.0,
    args,
  )
  m_audio_focus_request_builder__set_accepts_delayed_focus_gain.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFocusRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFocusRequest_Builder::from_jobject(obj)
  }
}

///|
let m_audio_focus_request_builder__set_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest$Builder", b"setAudioAttributes", b"(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;",
  false,
)

///|
/// Sets the `AudioAttributes` to be associated with the focus request, and which describe the use case for which focus is requested.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder#setAudioAttributes(android.media.AudioAttributes)>
pub fn[T : IsAudioAttributes] AudioFocusRequest_Builder::set_audio_attributes(
  self : AudioFocusRequest_Builder,
  attributes : T,
) -> AudioFocusRequest_Builder {
  let value = m_audio_focus_request_builder__set_audio_attributes.invoke_obj_obj(
    self.0,
    attributes.as_audio_attributes().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFocusRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFocusRequest_Builder::from_jobject(obj)
  }
}

///|
let m_audio_focus_request_builder__set_focus_gain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest$Builder", b"setFocusGain", b"(I)Landroid/media/AudioFocusRequest$Builder;",
  false,
)

///|
/// Sets the type of focus gain that will be requested.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder#setFocusGain(int)>
pub fn AudioFocusRequest_Builder::set_focus_gain(
  self : AudioFocusRequest_Builder,
  focus_gain : Int32,
) -> AudioFocusRequest_Builder {
  let value = m_audio_focus_request_builder__set_focus_gain.invoke_obj_i32(
    self.0,
    focus_gain,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFocusRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFocusRequest_Builder::from_jobject(obj)
  }
}

///|
let m_audio_focus_request_builder__set_force_ducking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest$Builder", b"setForceDucking", b"(Z)Landroid/media/AudioFocusRequest$Builder;",
  false,
)

///|
/// Marks this focus request as forcing ducking, regardless of the conditions in which the system would or would not enforce ducking.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder#setForceDucking(boolean)>
pub fn AudioFocusRequest_Builder::set_force_ducking(
  self : AudioFocusRequest_Builder,
  force_ducking : Bool,
) -> AudioFocusRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_audio_focus_request_builder__set_force_ducking.borrow_args(1)
  args.set_bool(0, force_ducking)
  let value = m_audio_focus_request_builder__set_force_ducking.invoke_obj(
    self.0,
    args,
  )
  m_audio_focus_request_builder__set_force_ducking.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFocusRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFocusRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioFocusRequest_Builder::set_force_ducking_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_focus_request_builder__set_on_audio_focus_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest$Builder", b"setOnAudioFocusChangeListener", b"(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;",
  false,
)

///|
/// Sets the listener called when audio focus changes after being requested with `AudioManager#requestAudioFocus(AudioFocusRequest)`, and until being abandoned with `AudioManager#abandonAudioFocusRequest(AudioFocusRequest)`.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder#setOnAudioFocusChangeListener(android.media.AudioManager.OnAudioFocusChangeListener)>
pub fn[T : IsAudioManager_OnAudioFocusChangeListener] AudioFocusRequest_Builder::set_on_audio_focus_change_listener(
  self : AudioFocusRequest_Builder,
  listener : T,
) -> AudioFocusRequest_Builder {
  let value = m_audio_focus_request_builder__set_on_audio_focus_change_listener.invoke_obj_obj(
    self.0,
    listener.as_audio_manager_on_audio_focus_change_listener().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFocusRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFocusRequest_Builder::from_jobject(obj)
  }
}

///|
let m_audio_focus_request_builder__set_on_audio_focus_change_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest$Builder", b"setOnAudioFocusChangeListener", b"(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/os/Handler;)Landroid/media/AudioFocusRequest$Builder;",
  false,
)

///|
/// Sets the listener called when audio focus changes after being requested with `AudioManager#requestAudioFocus(AudioFocusRequest)`, and until being abandoned with `AudioManager#abandonAudioFocusRequest(AudioFocusRequest)`.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder#setOnAudioFocusChangeListener(android.media.AudioManager.OnAudioFocusChangeListener,%20android.os.Handler)>
pub fn[
  T0 : IsAudioManager_OnAudioFocusChangeListener,
  T1 : @AndroidOs.IsHandler,
] AudioFocusRequest_Builder::set_on_audio_focus_change_listener_handler(
  self : AudioFocusRequest_Builder,
  listener : T0,
  handler : T1,
) -> AudioFocusRequest_Builder {
  let value = m_audio_focus_request_builder__set_on_audio_focus_change_listener_handler.invoke_obj_obj_obj(
    self.0,
    listener.as_audio_manager_on_audio_focus_change_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFocusRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFocusRequest_Builder::from_jobject(obj)
  }
}

///|
let m_audio_focus_request_builder__set_will_pause_when_ducked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioFocusRequest$Builder", b"setWillPauseWhenDucked", b"(Z)Landroid/media/AudioFocusRequest$Builder;",
  false,
)

///|
/// Declare the intended behavior of the application with regards to audio ducking.
/// Docs: <https://developer.android.com/reference/android/media/AudioFocusRequest.Builder#setWillPauseWhenDucked(boolean)>
pub fn AudioFocusRequest_Builder::set_will_pause_when_ducked(
  self : AudioFocusRequest_Builder,
  pause_on_duck : Bool,
) -> AudioFocusRequest_Builder {
  let args = m_audio_focus_request_builder__set_will_pause_when_ducked.borrow_args(
    1,
  )
  args.set_bool(0, pause_on_duck)
  let value = m_audio_focus_request_builder__set_will_pause_when_ducked.invoke_obj(
    self.0,
    args,
  )
  m_audio_focus_request_builder__set_will_pause_when_ducked.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFocusRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFocusRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioFocusRequest_Builder::cast(
  obj : T,
) -> AudioFocusRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

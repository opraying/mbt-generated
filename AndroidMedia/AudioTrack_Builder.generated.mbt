///|
/// Builder class for `AudioTrack` objects.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder>
/// java: android.media.AudioTrack$Builder
pub struct AudioTrack_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioTrack_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack_Builder with fn from_jobject(obj) {
  AudioTrack_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack_Builder with fn static_class_name() {
  Some(b"android/media/AudioTrack$Builder")
}

///|
pub impl Eq for AudioTrack_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioTrack_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioTrack_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioTrack_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioTrack_Builder with Eq::{equal, not_equal}

///|
pub extend AudioTrack_Builder with Hash::{hash_combine, hash}

///|
pub extend AudioTrack_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioTrack_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioTrack_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioTrack_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioTrack_Builder {
  fn as_audio_track_builder(Self) -> AudioTrack_Builder
}

///|
pub impl IsAudioTrack_Builder for AudioTrack_Builder with fn as_audio_track_builder(
  self,
) {
  self
}

///|
pub extend AudioTrack_Builder with IsAudioTrack_Builder::{
  as_audio_track_builder,
}

///|
pub impl @JavaLang.IsObject for AudioTrack_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioTrack_Builder with @JavaLang.IsObject::{as_object}

///|
let m_audio_track_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"build", b"()Landroid/media/AudioTrack;",
  false,
)

///|
/// Builds an `AudioTrack` instance initialized with all the parameters set on this Builder.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#build()>
pub fn AudioTrack_Builder::build(self : AudioTrack_Builder) -> AudioTrack {
  let value = m_audio_track_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioTrack::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioTrack::from_jobject(obj)
  }
}

///|
let m_audio_track_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs a new Builder with the default values as described above.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#Builder()>
pub fn AudioTrack_Builder::new() -> AudioTrack_Builder {
  let made = m_audio_track_builder__new.invoke_new_0()
  match made {
    Some(obj) => AudioTrack_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioTrack_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_track_builder__set_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"setAudioAttributes", b"(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;",
  false,
)

///|
/// Sets the `AudioAttributes`.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#setAudioAttributes(android.media.AudioAttributes)>
pub fn[T : IsAudioAttributes] AudioTrack_Builder::set_audio_attributes(
  self : AudioTrack_Builder,
  attributes : T,
) -> AudioTrack_Builder {
  let value = m_audio_track_builder__set_audio_attributes.invoke_obj_obj(
    self.0,
    attributes.as_audio_attributes().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioTrack_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioTrack_Builder::from_jobject(obj)
  }
}

///|
let m_audio_track_builder__set_audio_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"setAudioFormat", b"(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;",
  false,
)

///|
/// Sets the format of the audio data to be played by the `AudioTrack`.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#setAudioFormat(android.media.AudioFormat)>
pub fn[T : IsAudioFormat] AudioTrack_Builder::set_audio_format(
  self : AudioTrack_Builder,
  format : T,
) -> AudioTrack_Builder {
  let value = m_audio_track_builder__set_audio_format.invoke_obj_obj(
    self.0,
    format.as_audio_format().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioTrack_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioTrack_Builder::from_jobject(obj)
  }
}

///|
let m_audio_track_builder__set_buffer_size_in_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"setBufferSizeInBytes", b"(I)Landroid/media/AudioTrack$Builder;",
  false,
)

///|
/// Sets the total size (in bytes) of the buffer where audio data is read from for playback.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#setBufferSizeInBytes(int)>
pub fn AudioTrack_Builder::set_buffer_size_in_bytes(
  self : AudioTrack_Builder,
  buffer_size_in_bytes : Int32,
) -> AudioTrack_Builder {
  let value = m_audio_track_builder__set_buffer_size_in_bytes.invoke_obj_i32(
    self.0,
    buffer_size_in_bytes,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioTrack_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioTrack_Builder::from_jobject(obj)
  }
}

///|
let m_audio_track_builder__set_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"setContext", b"(Landroid/content/Context;)Landroid/media/AudioTrack$Builder;",
  false,
)

///|
/// Sets the context the track belongs to.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#setContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AudioTrack_Builder::set_context(
  self : AudioTrack_Builder,
  context : T,
) -> AudioTrack_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_track_builder__set_context.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioTrack_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioTrack_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioTrack_Builder::set_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_track_builder__set_encapsulation_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"setEncapsulationMode", b"(I)Landroid/media/AudioTrack$Builder;",
  false,
)

///|
/// Sets the encapsulation mode.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#setEncapsulationMode(int)>
pub fn AudioTrack_Builder::set_encapsulation_mode(
  self : AudioTrack_Builder,
  encapsulation_mode : Int32,
) -> AudioTrack_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_track_builder__set_encapsulation_mode.invoke_obj_i32(
    self.0,
    encapsulation_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioTrack_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioTrack_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioTrack_Builder::set_encapsulation_mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_track_builder__set_offloaded_playback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"setOffloadedPlayback", b"(Z)Landroid/media/AudioTrack$Builder;",
  false,
)

///|
/// Sets whether this track will play through the offloaded audio path.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#setOffloadedPlayback(boolean)>
pub fn AudioTrack_Builder::set_offloaded_playback(
  self : AudioTrack_Builder,
  offload : Bool,
) -> AudioTrack_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_audio_track_builder__set_offloaded_playback.borrow_args(1)
  args.set_bool(0, offload)
  let value = m_audio_track_builder__set_offloaded_playback.invoke_obj(
    self.0,
    args,
  )
  m_audio_track_builder__set_offloaded_playback.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioTrack_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioTrack_Builder::from_jobject(obj)
  }
}

///|
pub fn AudioTrack_Builder::set_offloaded_playback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_track_builder__set_performance_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"setPerformanceMode", b"(I)Landroid/media/AudioTrack$Builder;",
  false,
)

///|
/// Sets the `AudioTrack` performance mode.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#setPerformanceMode(int)>
pub fn AudioTrack_Builder::set_performance_mode(
  self : AudioTrack_Builder,
  performance_mode : Int32,
) -> AudioTrack_Builder {
  let value = m_audio_track_builder__set_performance_mode.invoke_obj_i32(
    self.0,
    performance_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioTrack_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioTrack_Builder::from_jobject(obj)
  }
}

///|
let m_audio_track_builder__set_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"setSessionId", b"(I)Landroid/media/AudioTrack$Builder;",
  false,
)

///|
/// Sets the session ID the `AudioTrack` will be attached to.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#setSessionId(int)>
pub fn AudioTrack_Builder::set_session_id(
  self : AudioTrack_Builder,
  session_id : Int32,
) -> AudioTrack_Builder {
  let value = m_audio_track_builder__set_session_id.invoke_obj_i32(
    self.0,
    session_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioTrack_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioTrack_Builder::from_jobject(obj)
  }
}

///|
let m_audio_track_builder__set_transfer_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$Builder", b"setTransferMode", b"(I)Landroid/media/AudioTrack$Builder;",
  false,
)

///|
/// Sets the mode under which buffers of audio data are transferred from the `AudioTrack` to the framework.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.Builder#setTransferMode(int)>
pub fn AudioTrack_Builder::set_transfer_mode(
  self : AudioTrack_Builder,
  mode : Int32,
) -> AudioTrack_Builder {
  let value = m_audio_track_builder__set_transfer_mode.invoke_obj_i32(
    self.0,
    mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioTrack_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioTrack_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioTrack_Builder::cast(
  obj : T,
) -> AudioTrack_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// The AudioTrack class manages and plays a single audio resource for Java applications.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack>
/// java: android.media.AudioTrack
pub struct AudioTrack(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioTrack with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack with fn from_jobject(obj) {
  AudioTrack(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack with fn static_class_name() {
  Some(b"android/media/AudioTrack")
}

///|
pub impl Eq for AudioTrack with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioTrack with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioTrack with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioTrack with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioTrack with Eq::{equal, not_equal}

///|
pub extend AudioTrack with Hash::{hash_combine, hash}

///|
pub extend AudioTrack with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioTrack with fn to_repr(self) {
  @debug.Repr::opaque_("AudioTrack", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AudioTrack with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioTrack {
  fn as_audio_track(Self) -> AudioTrack
}

///|
pub impl IsAudioTrack for AudioTrack with fn as_audio_track(self) {
  self
}

///|
pub extend AudioTrack with IsAudioTrack::{as_audio_track}

///|
pub impl IsAudioRouting for AudioTrack with fn as_audio_routing(self) {
  AudioRouting::from_jobject(self.0)
}

///|
pub extend AudioTrack with IsAudioRouting::{as_audio_routing}

///|
pub impl IsVolumeAutomation for AudioTrack with fn as_volume_automation(self) {
  VolumeAutomation::from_jobject(self.0)
}

///|
pub extend AudioTrack with IsVolumeAutomation::{as_volume_automation}

///|
pub impl @JavaLang.IsObject for AudioTrack with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioTrack with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#DUAL_MONO_MODE_LL>
pub const AudioTrack_DUAL_MONO_MODE_LL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#DUAL_MONO_MODE_LR>
pub const AudioTrack_DUAL_MONO_MODE_LR : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#DUAL_MONO_MODE_OFF>
pub const AudioTrack_DUAL_MONO_MODE_OFF : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#DUAL_MONO_MODE_RR>
pub const AudioTrack_DUAL_MONO_MODE_RR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#ENCAPSULATION_METADATA_TYPE_DVB_AD_DESCRIPTOR>
pub const AudioTrack_ENCAPSULATION_METADATA_TYPE_DVB_AD_DESCRIPTOR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#ENCAPSULATION_METADATA_TYPE_FRAMEWORK_TUNER>
pub const AudioTrack_ENCAPSULATION_METADATA_TYPE_FRAMEWORK_TUNER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#ENCAPSULATION_METADATA_TYPE_SUPPLEMENTARY_AUDIO_PLACEMENT>
pub const AudioTrack_ENCAPSULATION_METADATA_TYPE_SUPPLEMENTARY_AUDIO_PLACEMENT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#ENCAPSULATION_MODE_ELEMENTARY_STREAM>
pub const AudioTrack_ENCAPSULATION_MODE_ELEMENTARY_STREAM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#ENCAPSULATION_MODE_NONE>
pub const AudioTrack_ENCAPSULATION_MODE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#ERROR>
pub const AudioTrack_ERROR : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#ERROR_BAD_VALUE>
pub const AudioTrack_ERROR_BAD_VALUE : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#ERROR_DEAD_OBJECT>
pub const AudioTrack_ERROR_DEAD_OBJECT : Int32 = -6

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#ERROR_INVALID_OPERATION>
pub const AudioTrack_ERROR_INVALID_OPERATION : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#MODE_STATIC>
pub const AudioTrack_MODE_STATIC : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#MODE_STREAM>
pub const AudioTrack_MODE_STREAM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#PERFORMANCE_MODE_LOW_LATENCY>
pub const AudioTrack_PERFORMANCE_MODE_LOW_LATENCY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#PERFORMANCE_MODE_NONE>
pub const AudioTrack_PERFORMANCE_MODE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#PERFORMANCE_MODE_POWER_SAVING>
pub const AudioTrack_PERFORMANCE_MODE_POWER_SAVING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#PLAYSTATE_PAUSED>
pub const AudioTrack_PLAYSTATE_PAUSED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#PLAYSTATE_PLAYING>
pub const AudioTrack_PLAYSTATE_PLAYING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#PLAYSTATE_STOPPED>
pub const AudioTrack_PLAYSTATE_STOPPED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#STATE_INITIALIZED>
pub const AudioTrack_STATE_INITIALIZED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#STATE_NO_STATIC_DATA>
pub const AudioTrack_STATE_NO_STATIC_DATA : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#STATE_UNINITIALIZED>
pub const AudioTrack_STATE_UNINITIALIZED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#SUCCESS>
pub const AudioTrack_SUCCESS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#SUPPLEMENTARY_AUDIO_PLACEMENT_LEFT>
pub const AudioTrack_SUPPLEMENTARY_AUDIO_PLACEMENT_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#SUPPLEMENTARY_AUDIO_PLACEMENT_NORMAL>
pub const AudioTrack_SUPPLEMENTARY_AUDIO_PLACEMENT_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#SUPPLEMENTARY_AUDIO_PLACEMENT_RIGHT>
pub const AudioTrack_SUPPLEMENTARY_AUDIO_PLACEMENT_RIGHT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#WRITE_BLOCKING>
pub const AudioTrack_WRITE_BLOCKING : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#WRITE_NON_BLOCKING>
pub const AudioTrack_WRITE_NON_BLOCKING : Int32 = 1

///|
let m_audio_track__add_on_codec_format_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"addOnCodecFormatChangedListener", b"(Ljava/util/concurrent/Executor;Landroid/media/AudioTrack$OnCodecFormatChangedListener;)V",
  false,
)

///|
/// Adds an `OnCodecFormatChangedListener` to receive notifications of codec format change events on this `AudioTrack`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#addOnCodecFormatChangedListener(java.util.concurrent.Executor,%20android.media.AudioTrack.OnCodecFormatChangedListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsAudioTrack_OnCodecFormatChangedListener,
] AudioTrack::add_on_codec_format_changed_listener(
  self : AudioTrack,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_audio_track__add_on_codec_format_changed_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_audio_track_on_codec_format_changed_listener().as_jobject(),
  )
}

///|
pub fn AudioTrack::add_on_codec_format_changed_listener_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_track__add_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"addOnRoutingChangedListener", b"(Landroid/media/AudioTrack$OnRoutingChangedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#addOnRoutingChangedListener(android.media.AudioTrack.OnRoutingChangedListener,%20android.os.Handler)>
pub fn[T0 : IsAudioTrack_OnRoutingChangedListener, T1 : @AndroidOs.IsHandler] AudioTrack::add_on_routing_changed_listener(
  self : AudioTrack,
  listener : T0,
  handler : T1,
) -> Unit {
  m_audio_track__add_on_routing_changed_listener.invoke_void_obj_obj(
    self.0,
    listener.as_audio_track_on_routing_changed_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_audio_track__add_on_routing_changed_listener_on_routing_changed_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"addOnRoutingChangedListener", b"(Landroid/media/AudioRouting$OnRoutingChangedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Adds an `AudioRouting.OnRoutingChangedListener` to receive notifications of routing changes on this AudioTrack.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#addOnRoutingChangedListener(android.media.AudioRouting.OnRoutingChangedListener,%20android.os.Handler)>
pub fn[T0 : IsAudioRouting_OnRoutingChangedListener, T1 : @AndroidOs.IsHandler] AudioTrack::add_on_routing_changed_listener_on_routing_changed_listener_handler(
  self : AudioTrack,
  listener : T0,
  handler : T1,
) -> Unit {
  m_audio_track__add_on_routing_changed_listener_on_routing_changed_listener_handler.invoke_void_obj_obj(
    self.0,
    listener.as_audio_routing_on_routing_changed_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_audio_track__attach_aux_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"attachAuxEffect", b"(I)I", false,
)

///|
/// Attaches an auxiliary effect to the audio track.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#attachAuxEffect(int)>
pub fn AudioTrack::attach_aux_effect(
  self : AudioTrack,
  effect_id : Int32,
) -> Int32 {
  let value = m_audio_track__attach_aux_effect.invoke_i32_i32(self.0, effect_id)
  value
}

///|
let m_audio_track__audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getAudioAttributes", b"()Landroid/media/AudioAttributes;",
  false,
)

///|
/// Returns the `AudioAttributes` used in configuration.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getAudioAttributes()>
pub fn AudioTrack::audio_attributes(
  self : AudioTrack,
) -> AudioAttributes raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_track__audio_attributes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioAttributes::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioAttributes::from_jobject(obj)
  }
}

///|
pub fn AudioTrack::audio_attributes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_track__audio_description_mix_leveld_b : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getAudioDescriptionMixLeveldB", b"()F", false,
)

///|
/// Returns the Audio Description mix level in dB.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getAudioDescriptionMixLeveldB()>
pub fn AudioTrack::audio_description_mix_leveld_b(
  self : AudioTrack,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_track__audio_description_mix_leveld_b.invoke_f32_0(self.0)
  value
}

///|
pub fn AudioTrack::audio_description_mix_leveld_b_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_track__audio_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getAudioFormat", b"()I", false,
)

///|
/// Returns the configured audio data encoding.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getAudioFormat()>
pub fn AudioTrack::audio_format(self : AudioTrack) -> Int32 {
  let value = m_audio_track__audio_format.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getAudioSessionId", b"()I", false,
)

///|
/// Returns the audio session ID.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getAudioSessionId()>
pub fn AudioTrack::audio_session_id(self : AudioTrack) -> Int32 {
  let value = m_audio_track__audio_session_id.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__buffer_capacity_in_frames : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getBufferCapacityInFrames", b"()I", false,
)

///|
/// Returns the maximum size of the AudioTrack buffer in frames.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getBufferCapacityInFrames()>
pub fn AudioTrack::buffer_capacity_in_frames(self : AudioTrack) -> Int32 {
  let value = m_audio_track__buffer_capacity_in_frames.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__buffer_size_in_frames : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getBufferSizeInFrames", b"()I", false,
)

///|
/// Returns the effective size of the AudioTrack buffer that the application writes to.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getBufferSizeInFrames()>
pub fn AudioTrack::buffer_size_in_frames(self : AudioTrack) -> Int32 {
  let value = m_audio_track__buffer_size_in_frames.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__channel_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getChannelConfiguration", b"()I", false,
)

///|
/// Returns the configured channel position mask.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getChannelConfiguration()>
pub fn AudioTrack::channel_configuration(self : AudioTrack) -> Int32 {
  let value = m_audio_track__channel_configuration.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__channel_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getChannelCount", b"()I", false,
)

///|
/// Returns the configured number of channels.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getChannelCount()>
pub fn AudioTrack::channel_count(self : AudioTrack) -> Int32 {
  let value = m_audio_track__channel_count.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__create_volume_shaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"createVolumeShaper", b"(Landroid/media/VolumeShaper$Configuration;)Landroid/media/VolumeShaper;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#createVolumeShaper(android.media.VolumeShaper.Configuration)>
pub fn[T : IsVolumeShaper_Configuration] AudioTrack::create_volume_shaper(
  self : AudioTrack,
  configuration : T,
) -> VolumeShaper {
  let value = m_audio_track__create_volume_shaper.invoke_obj_obj(
    self.0,
    configuration.as_volume_shaper_configuration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VolumeShaper::from_jobject(obj)
  }
}

///|
let m_audio_track__dual_mono_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getDualMonoMode", b"()I", false,
)

///|
/// Returns the Dual Mono mode presentation setting.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getDualMonoMode()>
pub fn AudioTrack::dual_mono_mode(
  self : AudioTrack,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_track__dual_mono_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioTrack::dual_mono_mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_track__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#finalize()>
pub fn AudioTrack::finalize(self : AudioTrack) -> Unit {
  m_audio_track__finalize.invoke_void_0(self.0)
}

///|
let m_audio_track__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"flush", b"()V", false,
)

///|
/// Flushes the audio data currently queued for playback.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#flush()>
pub fn AudioTrack::flush(self : AudioTrack) -> Unit {
  m_audio_track__flush.invoke_void_0(self.0)
}

///|
let m_audio_track__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getFormat", b"()Landroid/media/AudioFormat;", false,
)

///|
/// Returns the configured AudioTrack format.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getFormat()>
pub fn AudioTrack::format(self : AudioTrack) -> AudioFormat {
  let value = m_audio_track__format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFormat::from_jobject(obj)
  }
}

///|
let m_audio_track__get_min_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getMinBufferSize", b"(III)I", true,
)

///|
/// Returns the estimated minimum buffer size required for an AudioTrack object to be created in the `#MODE_STREAM` mode.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getMinBufferSize(int,%20int,%20int)>
pub fn AudioTrack::get_min_buffer_size(
  sample_rate_in_hz : Int32,
  channel_config : Int32,
  audio_format : Int32,
) -> Int32 {
  let args = m_audio_track__get_min_buffer_size.borrow_args(3)
  args.set_i32(0, sample_rate_in_hz)
  args.set_i32(1, channel_config)
  args.set_i32(2, audio_format)
  let value = m_audio_track__get_min_buffer_size.invoke_static_i32(args)
  m_audio_track__get_min_buffer_size.release_args()
  value
}

///|
let m_audio_track__get_native_output_sample_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getNativeOutputSampleRate", b"(I)I", true,
)

///|
/// Returns the output sample rate in Hz for the specified stream type.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getNativeOutputSampleRate(int)>
pub fn AudioTrack::get_native_output_sample_rate(stream_type : Int32) -> Int32 {
  let args = m_audio_track__get_native_output_sample_rate.borrow_args(1)
  args.set_i32(0, stream_type)
  let value = m_audio_track__get_native_output_sample_rate.invoke_static_i32(
    args,
  )
  m_audio_track__get_native_output_sample_rate.release_args()
  value
}

///|
let m_audio_track__get_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getTimestamp", b"(Landroid/media/AudioTimestamp;)Z",
  false,
)

///|
/// Poll for a timestamp on demand.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getTimestamp(android.media.AudioTimestamp)>
pub fn[T : IsAudioTimestamp] AudioTrack::get_timestamp(
  self : AudioTrack,
  timestamp : T,
) -> Bool {
  let value = m_audio_track__get_timestamp.invoke_bool_obj(
    self.0,
    timestamp.as_audio_timestamp().as_jobject(),
  )
  value
}

///|
let m_audio_track__is_direct_playback_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"isDirectPlaybackSupported", b"(Landroid/media/AudioFormat;Landroid/media/AudioAttributes;)Z",
  true,
)

///|
/// Returns whether direct playback of an audio format with the provided attributes is currently supported on the system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#isDirectPlaybackSupported(android.media.AudioFormat,%20android.media.AudioAttributes)>
pub fn[T0 : IsAudioFormat, T1 : IsAudioAttributes] AudioTrack::is_direct_playback_supported(
  format : T0,
  attributes : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_audio_track__is_direct_playback_supported.borrow_args(2)
  let held0 = format.as_audio_format().as_jobject()
  args.set_obj(0, held0)
  let held1 = attributes.as_audio_attributes().as_jobject()
  args.set_obj(1, held1)
  let value = m_audio_track__is_direct_playback_supported.invoke_static_bool(
    args,
  )
  m_audio_track__is_direct_playback_supported.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn AudioTrack::is_direct_playback_supported_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_track__is_offloaded_playback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"isOffloadedPlayback", b"()Z", false,
)

///|
/// Returns whether the track was built with `Builder#setOffloadedPlayback(boolean)` set to `true`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#isOffloadedPlayback()>
pub fn AudioTrack::is_offloaded_playback(
  self : AudioTrack,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_track__is_offloaded_playback.invoke_bool_0(self.0)
  value
}

///|
pub fn AudioTrack::is_offloaded_playback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_track__log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getLogSessionId", b"()Landroid/media/metrics/LogSessionId;",
  false,
)

///|
/// Returns the `LogSessionId`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getLogSessionId()>
pub fn AudioTrack::log_session_id(
  self : AudioTrack,
) -> @AndroidMediaMetrics.LogSessionId raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_track__log_session_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidMediaMetrics.LogSessionId::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidMediaMetrics.LogSessionId::from_jobject(obj)
  }
}

///|
pub fn AudioTrack::log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_track__max_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getMaxVolume", b"()F", true,
)

///|
/// Returns the maximum gain value, which is greater than or equal to 1.0.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getMaxVolume()>
pub fn AudioTrack::max_volume() -> Float {
  let value = m_audio_track__max_volume.invoke_static_f32_0()
  value
}

///|
let m_audio_track__metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getMetrics", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Return Metrics data about the current AudioTrack instance.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getMetrics()>
pub fn AudioTrack::metrics(
  self : AudioTrack,
) -> @AndroidOs.PersistableBundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_track__metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
  }
}

///|
pub fn AudioTrack::metrics_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_track__min_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getMinVolume", b"()F", true,
)

///|
/// Returns the minimum gain value, which is the constant 0.0.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getMinVolume()>
pub fn AudioTrack::min_volume() -> Float {
  let value = m_audio_track__min_volume.invoke_static_f32_0()
  value
}

///|
let m_audio_track__native_frame_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getNativeFrameCount", b"()I", false,
)

///|
/// Returns the frame count of the native AudioTrack buffer.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getNativeFrameCount()>
pub fn AudioTrack::native_frame_count(self : AudioTrack) -> Int32 {
  let value = m_audio_track__native_frame_count.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"<init>", b"(IIIIII)V", false,
)

///|
/// Class constructor.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#AudioTrack(int,%20int,%20int,%20int,%20int,%20int)>
pub fn AudioTrack::new(
  stream_type : Int32,
  sample_rate_in_hz : Int32,
  channel_config : Int32,
  audio_format : Int32,
  buffer_size_in_bytes : Int32,
  mode : Int32,
) -> AudioTrack {
  let args = m_audio_track__new.borrow_args(6)
  args.set_i32(0, stream_type)
  args.set_i32(1, sample_rate_in_hz)
  args.set_i32(2, channel_config)
  args.set_i32(3, audio_format)
  args.set_i32(4, buffer_size_in_bytes)
  args.set_i32(5, mode)
  let made = m_audio_track__new.invoke_new(args)
  m_audio_track__new.release_args()
  match made {
    Some(obj) => AudioTrack::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioTrack::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_track__new_audio_attributes_audio_format_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"<init>", b"(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;III)V",
  false,
)

///|
/// Class constructor with `AudioAttributes` and `AudioFormat`.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#AudioTrack(android.media.AudioAttributes,%20android.media.AudioFormat,%20int,%20int,%20int)>
pub fn[T0 : IsAudioAttributes, T1 : IsAudioFormat] AudioTrack::new_audio_attributes_audio_format_int_int_int(
  attributes : T0,
  format : T1,
  buffer_size_in_bytes : Int32,
  mode : Int32,
  session_id : Int32,
) -> AudioTrack {
  let args = m_audio_track__new_audio_attributes_audio_format_int_int_int.borrow_args(
    5,
  )
  let held0 = attributes.as_audio_attributes().as_jobject()
  args.set_obj(0, held0)
  let held1 = format.as_audio_format().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, buffer_size_in_bytes)
  args.set_i32(3, mode)
  args.set_i32(4, session_id)
  let made = m_audio_track__new_audio_attributes_audio_format_int_int_int.invoke_new(
    args,
  )
  m_audio_track__new_audio_attributes_audio_format_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AudioTrack::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioTrack::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_track__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"<init>", b"(IIIIIII)V", false,
)

///|
/// Class constructor with audio session.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#AudioTrack(int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn AudioTrack::new_int(
  stream_type : Int32,
  sample_rate_in_hz : Int32,
  channel_config : Int32,
  audio_format : Int32,
  buffer_size_in_bytes : Int32,
  mode : Int32,
  session_id : Int32,
) -> AudioTrack {
  let args = m_audio_track__new_int.borrow_args(7)
  args.set_i32(0, stream_type)
  args.set_i32(1, sample_rate_in_hz)
  args.set_i32(2, channel_config)
  args.set_i32(3, audio_format)
  args.set_i32(4, buffer_size_in_bytes)
  args.set_i32(5, mode)
  args.set_i32(6, session_id)
  let made = m_audio_track__new_int.invoke_new(args)
  m_audio_track__new_int.release_args()
  match made {
    Some(obj) => AudioTrack::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioTrack::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_track__notification_marker_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getNotificationMarkerPosition", b"()I", false,
)

///|
/// Returns marker position expressed in frames.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getNotificationMarkerPosition()>
pub fn AudioTrack::notification_marker_position(self : AudioTrack) -> Int32 {
  let value = m_audio_track__notification_marker_position.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__offload_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getOffloadDelay", b"()I", false,
)

///|
/// Return the decoder delay of an offloaded track, expressed in frames, previously set with `#setOffloadDelayPadding(int, int)`, or 0 if it was never modified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getOffloadDelay()>
pub fn AudioTrack::offload_delay(
  self : AudioTrack,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_track__offload_delay.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioTrack::offload_delay_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_track__offload_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getOffloadPadding", b"()I", false,
)

///|
/// Return the decoder padding of an offloaded track, expressed in frames, previously set with `#setOffloadDelayPadding(int, int)`, or 0 if it was never modified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getOffloadPadding()>
pub fn AudioTrack::offload_padding(
  self : AudioTrack,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_track__offload_padding.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioTrack::offload_padding_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_track__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"pause", b"()V", false,
)

///|
/// Pauses the playback of the audio data.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#pause()>
pub fn AudioTrack::pause(self : AudioTrack) -> Unit {
  m_audio_track__pause.invoke_void_0(self.0)
}

///|
let m_audio_track__performance_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getPerformanceMode", b"()I", false,
)

///|
/// Returns the current performance mode of the `AudioTrack`.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getPerformanceMode()>
pub fn AudioTrack::performance_mode(self : AudioTrack) -> Int32 {
  let value = m_audio_track__performance_mode.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__play : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"play", b"()V", false,
)

///|
/// Starts playing an AudioTrack.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#play()>
pub fn AudioTrack::play(self : AudioTrack) -> Unit {
  m_audio_track__play.invoke_void_0(self.0)
}

///|
let m_audio_track__play_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getPlayState", b"()I", false,
)

///|
/// Returns the playback state of the AudioTrack instance.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getPlayState()>
pub fn AudioTrack::play_state(self : AudioTrack) -> Int32 {
  let value = m_audio_track__play_state.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__playback_head_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getPlaybackHeadPosition", b"()I", false,
)

///|
/// Returns the playback head position expressed in frames.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getPlaybackHeadPosition()>
pub fn AudioTrack::playback_head_position(self : AudioTrack) -> Int32 {
  let value = m_audio_track__playback_head_position.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__playback_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getPlaybackParams", b"()Landroid/media/PlaybackParams;",
  false,
)

///|
/// Returns the current playback parameters.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getPlaybackParams()>
pub fn AudioTrack::playback_params(self : AudioTrack) -> PlaybackParams {
  let value = m_audio_track__playback_params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackParams::from_jobject(obj)
  }
}

///|
let m_audio_track__playback_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getPlaybackRate", b"()I", false,
)

///|
/// Returns the current playback sample rate rate in Hz.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getPlaybackRate()>
pub fn AudioTrack::playback_rate(self : AudioTrack) -> Int32 {
  let value = m_audio_track__playback_rate.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__position_notification_period : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getPositionNotificationPeriod", b"()I", false,
)

///|
/// Returns the notification update period expressed in frames.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getPositionNotificationPeriod()>
pub fn AudioTrack::position_notification_period(self : AudioTrack) -> Int32 {
  let value = m_audio_track__position_notification_period.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__preferred_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getPreferredDevice", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns the selected output specified by `#setPreferredDevice`.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getPreferredDevice()>
pub fn AudioTrack::preferred_device(self : AudioTrack) -> AudioDeviceInfo? {
  let value = m_audio_track__preferred_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
let m_audio_track__register_stream_event_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"registerStreamEventCallback", b"(Ljava/util/concurrent/Executor;Landroid/media/AudioTrack$StreamEventCallback;)V",
  false,
)

///|
/// Registers a callback for the notification of stream events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#registerStreamEventCallback(java.util.concurrent.Executor,%20android.media.AudioTrack.StreamEventCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsAudioTrack_StreamEventCallback,
] AudioTrack::register_stream_event_callback(
  self : AudioTrack,
  executor : T0,
  event_callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_track__register_stream_event_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    event_callback.as_audio_track_stream_event_callback().as_jobject(),
  )
}

///|
pub fn AudioTrack::register_stream_event_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_track__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"release", b"()V", false,
)

///|
/// Releases the native AudioTrack resources.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#release()>
pub fn AudioTrack::release(self : AudioTrack) -> Unit {
  m_audio_track__release.invoke_void_0(self.0)
}

///|
let m_audio_track__reload_static_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"reloadStaticData", b"()I", false,
)

///|
/// Sets the playback head position within the static buffer to zero, that is it rewinds to start of static buffer.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#reloadStaticData()>
pub fn AudioTrack::reload_static_data(self : AudioTrack) -> Int32 {
  let value = m_audio_track__reload_static_data.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__remove_on_codec_format_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"removeOnCodecFormatChangedListener", b"(Landroid/media/AudioTrack$OnCodecFormatChangedListener;)V",
  false,
)

///|
/// Removes an `OnCodecFormatChangedListener` which has been previously added to receive codec format change events.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#removeOnCodecFormatChangedListener(android.media.AudioTrack.OnCodecFormatChangedListener)>
pub fn[T : IsAudioTrack_OnCodecFormatChangedListener] AudioTrack::remove_on_codec_format_changed_listener(
  self : AudioTrack,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_audio_track__remove_on_codec_format_changed_listener.invoke_void_obj(
    self.0,
    listener.as_audio_track_on_codec_format_changed_listener().as_jobject(),
  )
}

///|
pub fn AudioTrack::remove_on_codec_format_changed_listener_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_track__remove_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"removeOnRoutingChangedListener", b"(Landroid/media/AudioTrack$OnRoutingChangedListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#removeOnRoutingChangedListener(android.media.AudioTrack.OnRoutingChangedListener)>
pub fn[T : IsAudioTrack_OnRoutingChangedListener] AudioTrack::remove_on_routing_changed_listener(
  self : AudioTrack,
  listener : T,
) -> Unit {
  m_audio_track__remove_on_routing_changed_listener.invoke_void_obj(
    self.0,
    listener.as_audio_track_on_routing_changed_listener().as_jobject(),
  )
}

///|
let m_audio_track__remove_on_routing_changed_listener_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"removeOnRoutingChangedListener", b"(Landroid/media/AudioRouting$OnRoutingChangedListener;)V",
  false,
)

///|
/// Removes an `AudioRouting.OnRoutingChangedListener` which has been previously added to receive rerouting notifications.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#removeOnRoutingChangedListener(android.media.AudioRouting.OnRoutingChangedListener)>
pub fn[T : IsAudioRouting_OnRoutingChangedListener] AudioTrack::remove_on_routing_changed_listener_on_routing_changed_listener(
  self : AudioTrack,
  listener : T,
) -> Unit {
  m_audio_track__remove_on_routing_changed_listener_on_routing_changed_listener.invoke_void_obj(
    self.0,
    listener.as_audio_routing_on_routing_changed_listener().as_jobject(),
  )
}

///|
let m_audio_track__routed_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getRoutedDevice", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns an `AudioDeviceInfo` identifying the current routing of this AudioTrack.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getRoutedDevice()>
pub fn AudioTrack::routed_device(self : AudioTrack) -> AudioDeviceInfo? {
  let value = m_audio_track__routed_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
let m_audio_track__sample_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getSampleRate", b"()I", false,
)

///|
/// Returns the configured audio source sample rate in Hz.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getSampleRate()>
pub fn AudioTrack::sample_rate(self : AudioTrack) -> Int32 {
  let value = m_audio_track__sample_rate.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__set_audio_description_mix_leveld_b : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setAudioDescriptionMixLeveldB", b"(F)Z", false,
)

///|
/// Sets the Audio Description mix level in dB.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setAudioDescriptionMixLeveldB(float)>
pub fn AudioTrack::set_audio_description_mix_leveld_b(
  self : AudioTrack,
  level : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_audio_track__set_audio_description_mix_leveld_b.borrow_args(1)
  args.set_f32(0, level)
  let value = m_audio_track__set_audio_description_mix_leveld_b.invoke_bool(
    self.0,
    args,
  )
  m_audio_track__set_audio_description_mix_leveld_b.release_args()
  value
}

///|
pub fn AudioTrack::set_audio_description_mix_leveld_b_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_track__set_aux_effect_send_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setAuxEffectSendLevel", b"(F)I", false,
)

///|
/// Sets the send level of the audio track to the attached auxiliary effect `#attachAuxEffect(int)`.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setAuxEffectSendLevel(float)>
pub fn AudioTrack::set_aux_effect_send_level(
  self : AudioTrack,
  level : Float,
) -> Int32 {
  let args = m_audio_track__set_aux_effect_send_level.borrow_args(1)
  args.set_f32(0, level)
  let value = m_audio_track__set_aux_effect_send_level.invoke_i32(self.0, args)
  m_audio_track__set_aux_effect_send_level.release_args()
  value
}

///|
let m_audio_track__set_buffer_size_in_frames : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setBufferSizeInFrames", b"(I)I", false,
)

///|
/// Limits the effective size of the AudioTrack buffer that the application writes to.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setBufferSizeInFrames(int)>
pub fn AudioTrack::set_buffer_size_in_frames(
  self : AudioTrack,
  buffer_size_in_frames : Int32,
) -> Int32 {
  let value = m_audio_track__set_buffer_size_in_frames.invoke_i32_i32(
    self.0,
    buffer_size_in_frames,
  )
  value
}

///|
let m_audio_track__set_dual_mono_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setDualMonoMode", b"(I)Z", false,
)

///|
/// Sets the Dual Mono mode presentation on the output device.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setDualMonoMode(int)>
pub fn AudioTrack::set_dual_mono_mode(
  self : AudioTrack,
  dual_mono_mode : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_track__set_dual_mono_mode.invoke_bool_i32(
    self.0,
    dual_mono_mode,
  )
  value
}

///|
pub fn AudioTrack::set_dual_mono_mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_track__set_log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setLogSessionId", b"(Landroid/media/metrics/LogSessionId;)V",
  false,
)

///|
/// Sets a `LogSessionId` instance to this AudioTrack for metrics collection.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setLogSessionId(android.media.metrics.LogSessionId)>
pub fn[T : @AndroidMediaMetrics.IsLogSessionId] AudioTrack::set_log_session_id(
  self : AudioTrack,
  log_session_id : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_audio_track__set_log_session_id.invoke_void_obj(
    self.0,
    log_session_id.as_log_session_id().as_jobject(),
  )
}

///|
pub fn AudioTrack::set_log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_track__set_loop_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setLoopPoints", b"(III)I", false,
)

///|
/// Sets the loop points and the loop count.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setLoopPoints(int,%20int,%20int)>
pub fn AudioTrack::set_loop_points(
  self : AudioTrack,
  start_in_frames : Int32,
  end_in_frames : Int32,
  loop_count : Int32,
) -> Int32 {
  let args = m_audio_track__set_loop_points.borrow_args(3)
  args.set_i32(0, start_in_frames)
  args.set_i32(1, end_in_frames)
  args.set_i32(2, loop_count)
  let value = m_audio_track__set_loop_points.invoke_i32(self.0, args)
  m_audio_track__set_loop_points.release_args()
  value
}

///|
let m_audio_track__set_notification_marker_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setNotificationMarkerPosition", b"(I)I", false,
)

///|
/// Sets the position of the notification marker.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setNotificationMarkerPosition(int)>
pub fn AudioTrack::set_notification_marker_position(
  self : AudioTrack,
  marker_in_frames : Int32,
) -> Int32 {
  let value = m_audio_track__set_notification_marker_position.invoke_i32_i32(
    self.0,
    marker_in_frames,
  )
  value
}

///|
let m_audio_track__set_offload_delay_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setOffloadDelayPadding", b"(II)V", false,
)

///|
/// Configures the delay and padding values for the current compressed stream playing in offload mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setOffloadDelayPadding(int,%20int)>
pub fn AudioTrack::set_offload_delay_padding(
  self : AudioTrack,
  delay_in_frames : Int32,
  padding_in_frames : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_track__set_offload_delay_padding.invoke_void_i32_i32(
    self.0,
    delay_in_frames,
    padding_in_frames,
  )
}

///|
pub fn AudioTrack::set_offload_delay_padding_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_track__set_offload_end_of_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setOffloadEndOfStream", b"()V", false,
)

///|
/// Declares that the last write() operation on this track provided the last buffer of this stream.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setOffloadEndOfStream()>
pub fn AudioTrack::set_offload_end_of_stream(
  self : AudioTrack,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_track__set_offload_end_of_stream.invoke_void_0(self.0)
}

///|
pub fn AudioTrack::set_offload_end_of_stream_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_track__set_playback_head_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setPlaybackHeadPosition", b"(I)I", false,
)

///|
/// Sets the playback head position within the static buffer.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setPlaybackHeadPosition(int)>
pub fn AudioTrack::set_playback_head_position(
  self : AudioTrack,
  position_in_frames : Int32,
) -> Int32 {
  let value = m_audio_track__set_playback_head_position.invoke_i32_i32(
    self.0,
    position_in_frames,
  )
  value
}

///|
let m_audio_track__set_playback_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setPlaybackParams", b"(Landroid/media/PlaybackParams;)V",
  false,
)

///|
/// Sets the playback parameters.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setPlaybackParams(android.media.PlaybackParams)>
pub fn[T : IsPlaybackParams] AudioTrack::set_playback_params(
  self : AudioTrack,
  params : T,
) -> Unit {
  m_audio_track__set_playback_params.invoke_void_obj(
    self.0,
    params.as_playback_params().as_jobject(),
  )
}

///|
let m_audio_track__set_playback_position_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setPlaybackPositionUpdateListener", b"(Landroid/media/AudioTrack$OnPlaybackPositionUpdateListener;)V",
  false,
)

///|
/// Sets the listener the AudioTrack notifies when a previously set marker is reached or for each periodic playback head position update.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setPlaybackPositionUpdateListener(android.media.AudioTrack.OnPlaybackPositionUpdateListener)>
pub fn[T : IsAudioTrack_OnPlaybackPositionUpdateListener] AudioTrack::set_playback_position_update_listener(
  self : AudioTrack,
  listener : T,
) -> Unit {
  m_audio_track__set_playback_position_update_listener.invoke_void_obj(
    self.0,
    listener.as_audio_track_on_playback_position_update_listener().as_jobject(),
  )
}

///|
let m_audio_track__set_playback_position_update_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setPlaybackPositionUpdateListener", b"(Landroid/media/AudioTrack$OnPlaybackPositionUpdateListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Sets the listener the AudioTrack notifies when a previously set marker is reached or for each periodic playback head position update.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setPlaybackPositionUpdateListener(android.media.AudioTrack.OnPlaybackPositionUpdateListener,%20android.os.Handler)>
pub fn[
  T0 : IsAudioTrack_OnPlaybackPositionUpdateListener,
  T1 : @AndroidOs.IsHandler,
] AudioTrack::set_playback_position_update_listener_handler(
  self : AudioTrack,
  listener : T0,
  handler : T1,
) -> Unit {
  m_audio_track__set_playback_position_update_listener_handler.invoke_void_obj_obj(
    self.0,
    listener.as_audio_track_on_playback_position_update_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_audio_track__set_playback_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setPlaybackRate", b"(I)I", false,
)

///|
/// Sets the playback sample rate for this track.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setPlaybackRate(int)>
pub fn AudioTrack::set_playback_rate(
  self : AudioTrack,
  sample_rate_in_hz : Int32,
) -> Int32 {
  let value = m_audio_track__set_playback_rate.invoke_i32_i32(
    self.0,
    sample_rate_in_hz,
  )
  value
}

///|
let m_audio_track__set_position_notification_period : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setPositionNotificationPeriod", b"(I)I", false,
)

///|
/// Sets the period for the periodic notification event.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setPositionNotificationPeriod(int)>
pub fn AudioTrack::set_position_notification_period(
  self : AudioTrack,
  period_in_frames : Int32,
) -> Int32 {
  let value = m_audio_track__set_position_notification_period.invoke_i32_i32(
    self.0,
    period_in_frames,
  )
  value
}

///|
let m_audio_track__set_preferred_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setPreferredDevice", b"(Landroid/media/AudioDeviceInfo;)Z",
  false,
)

///|
/// Specifies an audio device (via an `AudioDeviceInfo` object) to route the output from this AudioTrack.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setPreferredDevice(android.media.AudioDeviceInfo)>
pub fn[T : IsAudioDeviceInfo] AudioTrack::set_preferred_device(
  self : AudioTrack,
  device_info : T,
) -> Bool {
  let value = m_audio_track__set_preferred_device.invoke_bool_obj(
    self.0,
    device_info.as_audio_device_info().as_jobject(),
  )
  value
}

///|
let m_audio_track__set_presentation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setPresentation", b"(Landroid/media/AudioPresentation;)I",
  false,
)

///|
/// Sets the audio presentation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setPresentation(android.media.AudioPresentation)>
pub fn[T : IsAudioPresentation] AudioTrack::set_presentation(
  self : AudioTrack,
  presentation : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_track__set_presentation.invoke_i32_obj(
    self.0,
    presentation.as_audio_presentation().as_jobject(),
  )
  value
}

///|
pub fn AudioTrack::set_presentation_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_track__set_start_threshold_in_frames : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setStartThresholdInFrames", b"(I)I", false,
)

///|
/// Sets the streaming start threshold for an AudioTrack.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setStartThresholdInFrames(int)>
pub fn AudioTrack::set_start_threshold_in_frames(
  self : AudioTrack,
  start_threshold_in_frames : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_track__set_start_threshold_in_frames.invoke_i32_i32(
    self.0,
    start_threshold_in_frames,
  )
  value
}

///|
pub fn AudioTrack::set_start_threshold_in_frames_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_track__set_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setState", b"(I)V", false,
)

///|
/// Sets the initialization state of the instance.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setState(int)>
pub fn AudioTrack::set_state(self : AudioTrack, state : Int32) -> Unit {
  m_audio_track__set_state.invoke_void_i32(self.0, state)
}

///|
let m_audio_track__set_stereo_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setStereoVolume", b"(FF)I", false,
)

///|
/// Sets the specified left and right output gain values on the AudioTrack.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setStereoVolume(float,%20float)>
pub fn AudioTrack::set_stereo_volume(
  self : AudioTrack,
  left_gain : Float,
  right_gain : Float,
) -> Int32 {
  let args = m_audio_track__set_stereo_volume.borrow_args(2)
  args.set_f32(0, left_gain)
  args.set_f32(1, right_gain)
  let value = m_audio_track__set_stereo_volume.invoke_i32(self.0, args)
  m_audio_track__set_stereo_volume.release_args()
  value
}

///|
let m_audio_track__set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"setVolume", b"(F)I", false,
)

///|
/// Sets the specified output gain value on all channels of this track.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#setVolume(float)>
pub fn AudioTrack::set_volume(self : AudioTrack, gain : Float) -> Int32 {
  let args = m_audio_track__set_volume.borrow_args(1)
  args.set_f32(0, gain)
  let value = m_audio_track__set_volume.invoke_i32(self.0, args)
  m_audio_track__set_volume.release_args()
  value
}

///|
let m_audio_track__start_threshold_in_frames : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getStartThresholdInFrames", b"()I", false,
)

///|
/// Returns the streaming start threshold of the AudioTrack.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getStartThresholdInFrames()>
pub fn AudioTrack::start_threshold_in_frames(
  self : AudioTrack,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_track__start_threshold_in_frames.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioTrack::start_threshold_in_frames_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_track__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getState", b"()I", false,
)

///|
/// Returns the state of the AudioTrack instance.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getState()>
pub fn AudioTrack::state(self : AudioTrack) -> Int32 {
  let value = m_audio_track__state.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"stop", b"()V", false,
)

///|
/// Stops playing the audio data.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#stop()>
pub fn AudioTrack::stop(self : AudioTrack) -> Unit {
  m_audio_track__stop.invoke_void_0(self.0)
}

///|
let m_audio_track__stream_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getStreamType", b"()I", false,
)

///|
/// Returns the volume stream type of this AudioTrack.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getStreamType()>
pub fn AudioTrack::stream_type(self : AudioTrack) -> Int32 {
  let value = m_audio_track__stream_type.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__underrun_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"getUnderrunCount", b"()I", false,
)

///|
/// Returns the number of underrun occurrences in the application-level write buffer since the AudioTrack was created.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#getUnderrunCount()>
pub fn AudioTrack::underrun_count(self : AudioTrack) -> Int32 {
  let value = m_audio_track__underrun_count.invoke_i32_0(self.0)
  value
}

///|
let m_audio_track__unregister_stream_event_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"unregisterStreamEventCallback", b"(Landroid/media/AudioTrack$StreamEventCallback;)V",
  false,
)

///|
/// Unregisters the callback for notification of stream events, previously registered with `#registerStreamEventCallback(Executor, StreamEventCallback)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#unregisterStreamEventCallback(android.media.AudioTrack.StreamEventCallback)>
pub fn[T : IsAudioTrack_StreamEventCallback] AudioTrack::unregister_stream_event_callback(
  self : AudioTrack,
  event_callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_track__unregister_stream_event_callback.invoke_void_obj(
    self.0,
    event_callback.as_audio_track_stream_event_callback().as_jobject(),
  )
}

///|
pub fn AudioTrack::unregister_stream_event_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_track__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"write", b"([BII)I", false,
)

///|
/// Writes the audio data to the audio sink for playback (streaming mode), or copies audio data for later playback (static buffer mode).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#write(byte[],%20int,%20int)>
pub fn AudioTrack::write(
  self : AudioTrack,
  audio_data : @JniRuntime.JByteArray,
  offset_in_bytes : Int32,
  size_in_bytes : Int32,
) -> Int32 {
  let args = m_audio_track__write.borrow_args(3)
  let held0 = audio_data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset_in_bytes)
  args.set_i32(2, size_in_bytes)
  let value = m_audio_track__write.invoke_i32(self.0, args)
  m_audio_track__write.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_track__write_array_float_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"write", b"([FIII)I", false,
)

///|
/// Writes the audio data to the audio sink for playback (streaming mode), or copies audio data for later playback (static buffer mode).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#write(float[],%20int,%20int,%20int)>
pub fn AudioTrack::write_array_float_int_int_int(
  self : AudioTrack,
  audio_data : @JniRuntime.JFloatArray,
  offset_in_floats : Int32,
  size_in_floats : Int32,
  write_mode : Int32,
) -> Int32 {
  let args = m_audio_track__write_array_float_int_int_int.borrow_args(4)
  let held0 = audio_data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset_in_floats)
  args.set_i32(2, size_in_floats)
  args.set_i32(3, write_mode)
  let value = m_audio_track__write_array_float_int_int_int.invoke_i32(
    self.0,
    args,
  )
  m_audio_track__write_array_float_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_track__write_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"write", b"([SII)I", false,
)

///|
/// Writes the audio data to the audio sink for playback (streaming mode), or copies audio data for later playback (static buffer mode).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#write(short[],%20int,%20int)>
pub fn AudioTrack::write_array_short_int_int(
  self : AudioTrack,
  audio_data : @JniRuntime.JShortArray,
  offset_in_shorts : Int32,
  size_in_shorts : Int32,
) -> Int32 {
  let args = m_audio_track__write_array_short_int_int.borrow_args(3)
  let held0 = audio_data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset_in_shorts)
  args.set_i32(2, size_in_shorts)
  let value = m_audio_track__write_array_short_int_int.invoke_i32(self.0, args)
  m_audio_track__write_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_track__write_array_short_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"write", b"([SIII)I", false,
)

///|
/// Writes the audio data to the audio sink for playback (streaming mode), or copies audio data for later playback (static buffer mode).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#write(short[],%20int,%20int,%20int)>
pub fn AudioTrack::write_array_short_int_int_int(
  self : AudioTrack,
  audio_data : @JniRuntime.JShortArray,
  offset_in_shorts : Int32,
  size_in_shorts : Int32,
  write_mode : Int32,
) -> Int32 {
  let args = m_audio_track__write_array_short_int_int_int.borrow_args(4)
  let held0 = audio_data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset_in_shorts)
  args.set_i32(2, size_in_shorts)
  args.set_i32(3, write_mode)
  let value = m_audio_track__write_array_short_int_int_int.invoke_i32(
    self.0,
    args,
  )
  m_audio_track__write_array_short_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_track__write_byte_buffer_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"write", b"(Ljava/nio/ByteBuffer;II)I", false,
)

///|
/// Writes the audio data to the audio sink for playback (streaming mode), or copies audio data for later playback (static buffer mode).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#write(java.nio.ByteBuffer,%20int,%20int)>
pub fn[T : @JavaNio.IsByteBuffer] AudioTrack::write_byte_buffer_int_int(
  self : AudioTrack,
  audio_data : T,
  size_in_bytes : Int32,
  write_mode : Int32,
) -> Int32 {
  let args = m_audio_track__write_byte_buffer_int_int.borrow_args(3)
  let held0 = audio_data.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, size_in_bytes)
  args.set_i32(2, write_mode)
  let value = m_audio_track__write_byte_buffer_int_int.invoke_i32(self.0, args)
  m_audio_track__write_byte_buffer_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_track__write_byte_buffer_int_int_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"write", b"(Ljava/nio/ByteBuffer;IIJ)I", false,
)

///|
/// Writes the audio data to the audio sink for playback in streaming mode on a HW_AV_SYNC track.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#write(java.nio.ByteBuffer,%20int,%20int,%20long)>
pub fn[T : @JavaNio.IsByteBuffer] AudioTrack::write_byte_buffer_int_int_long(
  self : AudioTrack,
  audio_data : T,
  size_in_bytes : Int32,
  write_mode : Int32,
  timestamp : Int64,
) -> Int32 {
  let args = m_audio_track__write_byte_buffer_int_int_long.borrow_args(4)
  let held0 = audio_data.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, size_in_bytes)
  args.set_i32(2, write_mode)
  args.set_i64(3, timestamp)
  let value = m_audio_track__write_byte_buffer_int_int_long.invoke_i32(
    self.0,
    args,
  )
  m_audio_track__write_byte_buffer_int_int_long.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_track__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack", b"write", b"([BIII)I", false,
)

///|
/// Writes the audio data to the audio sink for playback (streaming mode), or copies audio data for later playback (static buffer mode).
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack#write(byte[],%20int,%20int,%20int)>
pub fn AudioTrack::write_int(
  self : AudioTrack,
  audio_data : @JniRuntime.JByteArray,
  offset_in_bytes : Int32,
  size_in_bytes : Int32,
  write_mode : Int32,
) -> Int32 {
  let args = m_audio_track__write_int.borrow_args(4)
  let held0 = audio_data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset_in_bytes)
  args.set_i32(2, size_in_bytes)
  args.set_i32(3, write_mode)
  let value = m_audio_track__write_int.invoke_i32(self.0, args)
  m_audio_track__write_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioTrack::cast(obj : T) -> AudioTrack? {
  @JniRuntime.cast(obj.as_jobject())
}

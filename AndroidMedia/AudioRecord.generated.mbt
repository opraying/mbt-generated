///|
/// The AudioRecord class manages the audio resources for Java applications to record audio from the audio input hardware of the platform.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord>
/// java: android.media.AudioRecord
pub struct AudioRecord(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioRecord with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioRecord with fn from_jobject(obj) {
  AudioRecord(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioRecord with fn static_class_name() {
  Some(b"android/media/AudioRecord")
}

///|
pub impl Eq for AudioRecord with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioRecord with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioRecord with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioRecord with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioRecord with Eq::{equal, not_equal}

///|
pub extend AudioRecord with Hash::{hash_combine, hash}

///|
pub extend AudioRecord with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioRecord with fn to_repr(self) {
  @debug.Repr::opaque_("AudioRecord", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AudioRecord with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioRecord {
  fn as_audio_record(Self) -> AudioRecord
}

///|
pub impl IsAudioRecord for AudioRecord with fn as_audio_record(self) {
  self
}

///|
pub extend AudioRecord with IsAudioRecord::{as_audio_record}

///|
pub impl IsAudioRecordingMonitor for AudioRecord with fn as_audio_recording_monitor(
  self,
) {
  AudioRecordingMonitor::from_jobject(self.0)
}

///|
pub extend AudioRecord with IsAudioRecordingMonitor::{
  as_audio_recording_monitor,
}

///|
pub impl IsAudioRouting for AudioRecord with fn as_audio_routing(self) {
  AudioRouting::from_jobject(self.0)
}

///|
pub extend AudioRecord with IsAudioRouting::{as_audio_routing}

///|
pub impl IsMicrophoneDirection for AudioRecord with fn as_microphone_direction(
  self,
) {
  MicrophoneDirection::from_jobject(self.0)
}

///|
pub extend AudioRecord with IsMicrophoneDirection::{as_microphone_direction}

///|
pub impl @JavaLang.IsObject for AudioRecord with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioRecord with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#ERROR>
pub const AudioRecord_ERROR : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#ERROR_BAD_VALUE>
pub const AudioRecord_ERROR_BAD_VALUE : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#ERROR_DEAD_OBJECT>
pub const AudioRecord_ERROR_DEAD_OBJECT : Int32 = -6

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#ERROR_INVALID_OPERATION>
pub const AudioRecord_ERROR_INVALID_OPERATION : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#READ_BLOCKING>
pub const AudioRecord_READ_BLOCKING : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#READ_NON_BLOCKING>
pub const AudioRecord_READ_NON_BLOCKING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#RECORDSTATE_RECORDING>
pub const AudioRecord_RECORDSTATE_RECORDING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#RECORDSTATE_STOPPED>
pub const AudioRecord_RECORDSTATE_STOPPED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#STATE_INITIALIZED>
pub const AudioRecord_STATE_INITIALIZED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#STATE_UNINITIALIZED>
pub const AudioRecord_STATE_UNINITIALIZED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#SUCCESS>
pub const AudioRecord_SUCCESS : Int32 = 0

///|
let m_audio_record__active_microphones : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getActiveMicrophones", b"()Ljava/util/List;", false,
)

///|
/// Returns a lists of `MicrophoneInfo` representing the active microphones.
/// signature: ()Ljava/util/List<Landroid/media/MicrophoneInfo;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getActiveMicrophones()>
pub fn AudioRecord::active_microphones(
  self : AudioRecord,
) -> @JavaUtil.List[MicrophoneInfo]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_record__active_microphones.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn AudioRecord::active_microphones_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_record__active_recording_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getActiveRecordingConfiguration", b"()Landroid/media/AudioRecordingConfiguration;",
  false,
)

///|
/// Returns the current active audio recording for this audio recorder.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getActiveRecordingConfiguration()>
pub fn AudioRecord::active_recording_configuration(
  self : AudioRecord,
) -> AudioRecordingConfiguration? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_record__active_recording_configuration.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AudioRecordingConfiguration::from_jobject(obj))
  }
}

///|
pub fn AudioRecord::active_recording_configuration_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_record__add_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"addOnRoutingChangedListener", b"(Landroid/media/AudioRecord$OnRoutingChangedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#addOnRoutingChangedListener(android.media.AudioRecord.OnRoutingChangedListener,%20android.os.Handler)>
pub fn[T0 : IsAudioRecord_OnRoutingChangedListener, T1 : @AndroidOs.IsHandler] AudioRecord::add_on_routing_changed_listener(
  self : AudioRecord,
  listener : T0,
  handler : T1,
) -> Unit {
  m_audio_record__add_on_routing_changed_listener.invoke_void_obj_obj(
    self.0,
    listener.as_audio_record_on_routing_changed_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_audio_record__add_on_routing_changed_listener_on_routing_changed_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"addOnRoutingChangedListener", b"(Landroid/media/AudioRouting$OnRoutingChangedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Adds an `AudioRouting.OnRoutingChangedListener` to receive notifications of routing changes on this AudioRecord.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#addOnRoutingChangedListener(android.media.AudioRouting.OnRoutingChangedListener,%20android.os.Handler)>
pub fn[T0 : IsAudioRouting_OnRoutingChangedListener, T1 : @AndroidOs.IsHandler] AudioRecord::add_on_routing_changed_listener_on_routing_changed_listener_handler(
  self : AudioRecord,
  listener : T0,
  handler : T1,
) -> Unit {
  m_audio_record__add_on_routing_changed_listener_on_routing_changed_listener_handler.invoke_void_obj_obj(
    self.0,
    listener.as_audio_routing_on_routing_changed_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_audio_record__audio_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getAudioFormat", b"()I", false,
)

///|
/// Returns the configured audio data encoding.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getAudioFormat()>
pub fn AudioRecord::audio_format(self : AudioRecord) -> Int32 {
  let value = m_audio_record__audio_format.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getAudioSessionId", b"()I", false,
)

///|
/// Returns the audio session ID.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getAudioSessionId()>
pub fn AudioRecord::audio_session_id(self : AudioRecord) -> Int32 {
  let value = m_audio_record__audio_session_id.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__audio_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getAudioSource", b"()I", false,
)

///|
/// Returns the audio recording source.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getAudioSource()>
pub fn AudioRecord::audio_source(self : AudioRecord) -> Int32 {
  let value = m_audio_record__audio_source.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__buffer_size_in_frames : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getBufferSizeInFrames", b"()I", false,
)

///|
/// Returns the frame count of the native AudioRecord buffer.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getBufferSizeInFrames()>
pub fn AudioRecord::buffer_size_in_frames(self : AudioRecord) -> Int32 {
  let value = m_audio_record__buffer_size_in_frames.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__channel_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getChannelConfiguration", b"()I", false,
)

///|
/// Returns the configured channel position mask.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getChannelConfiguration()>
pub fn AudioRecord::channel_configuration(self : AudioRecord) -> Int32 {
  let value = m_audio_record__channel_configuration.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__channel_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getChannelCount", b"()I", false,
)

///|
/// Returns the configured number of channels.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getChannelCount()>
pub fn AudioRecord::channel_count(self : AudioRecord) -> Int32 {
  let value = m_audio_record__channel_count.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#finalize()>
pub fn AudioRecord::finalize(self : AudioRecord) -> Unit {
  m_audio_record__finalize.invoke_void_0(self.0)
}

///|
let m_audio_record__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getFormat", b"()Landroid/media/AudioFormat;", false,
)

///|
/// Returns the configured AudioRecord format.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getFormat()>
pub fn AudioRecord::format(self : AudioRecord) -> AudioFormat {
  let value = m_audio_record__format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AudioFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AudioFormat::from_jobject(obj)
  }
}

///|
let m_audio_record__get_min_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getMinBufferSize", b"(III)I", true,
)

///|
/// Returns the minimum buffer size required for the successful creation of an AudioRecord object, in byte units.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getMinBufferSize(int,%20int,%20int)>
pub fn AudioRecord::get_min_buffer_size(
  sample_rate_in_hz : Int32,
  channel_config : Int32,
  audio_format : Int32,
) -> Int32 {
  let args = m_audio_record__get_min_buffer_size.borrow_args(3)
  args.set_i32(0, sample_rate_in_hz)
  args.set_i32(1, channel_config)
  args.set_i32(2, audio_format)
  let value = m_audio_record__get_min_buffer_size.invoke_static_i32(args)
  m_audio_record__get_min_buffer_size.release_args()
  value
}

///|
let m_audio_record__get_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getTimestamp", b"(Landroid/media/AudioTimestamp;I)I",
  false,
)

///|
/// Poll for an `AudioTimestamp` on demand.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getTimestamp(android.media.AudioTimestamp,%20int)>
pub fn[T : IsAudioTimestamp] AudioRecord::get_timestamp(
  self : AudioRecord,
  out_timestamp : T,
  timebase : Int32,
) -> Int32 {
  let value = m_audio_record__get_timestamp.invoke_i32_obj_i32(
    self.0,
    out_timestamp.as_audio_timestamp().as_jobject(),
    timebase,
  )
  value
}

///|
let m_audio_record__is_privacy_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"isPrivacySensitive", b"()Z", false,
)

///|
/// Returns whether this AudioRecord is marked as privacy sensitive or not.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#isPrivacySensitive()>
pub fn AudioRecord::is_privacy_sensitive(
  self : AudioRecord,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_record__is_privacy_sensitive.invoke_bool_0(self.0)
  value
}

///|
pub fn AudioRecord::is_privacy_sensitive_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_record__log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getLogSessionId", b"()Landroid/media/metrics/LogSessionId;",
  false,
)

///|
/// Returns the `LogSessionId`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getLogSessionId()>
pub fn AudioRecord::log_session_id(
  self : AudioRecord,
) -> @AndroidMediaMetrics.LogSessionId raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_record__log_session_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidMediaMetrics.LogSessionId::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidMediaMetrics.LogSessionId::from_jobject(obj)
  }
}

///|
pub fn AudioRecord::log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_record__metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getMetrics", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Return Metrics data about the current AudioTrack instance.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getMetrics()>
pub fn AudioRecord::metrics(
  self : AudioRecord,
) -> @AndroidOs.PersistableBundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_record__metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
  }
}

///|
pub fn AudioRecord::metrics_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_record__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"<init>", b"(IIIII)V", false,
)

///|
/// Class constructor. Though some invalid parameters will result in an `IllegalArgumentException` exception, other errors do not.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#AudioRecord(int,%20int,%20int,%20int,%20int)>
pub fn AudioRecord::new(
  audio_source : Int32,
  sample_rate_in_hz : Int32,
  channel_config : Int32,
  audio_format : Int32,
  buffer_size_in_bytes : Int32,
) -> AudioRecord {
  let args = m_audio_record__new.borrow_args(5)
  args.set_i32(0, audio_source)
  args.set_i32(1, sample_rate_in_hz)
  args.set_i32(2, channel_config)
  args.set_i32(3, audio_format)
  args.set_i32(4, buffer_size_in_bytes)
  let made = m_audio_record__new.invoke_new(args)
  m_audio_record__new.release_args()
  match made {
    Some(obj) => AudioRecord::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioRecord::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_record__notification_marker_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getNotificationMarkerPosition", b"()I", false,
)

///|
/// Returns the notification marker position expressed in frames.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getNotificationMarkerPosition()>
pub fn AudioRecord::notification_marker_position(self : AudioRecord) -> Int32 {
  let value = m_audio_record__notification_marker_position.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__position_notification_period : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getPositionNotificationPeriod", b"()I", false,
)

///|
/// Returns the notification update period expressed in frames.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getPositionNotificationPeriod()>
pub fn AudioRecord::position_notification_period(self : AudioRecord) -> Int32 {
  let value = m_audio_record__position_notification_period.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__preferred_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getPreferredDevice", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns the selected input specified by `#setPreferredDevice`.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getPreferredDevice()>
pub fn AudioRecord::preferred_device(self : AudioRecord) -> AudioDeviceInfo? {
  let value = m_audio_record__preferred_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
let m_audio_record__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"read", b"(Ljava/nio/ByteBuffer;I)I", false,
)

///|
/// Reads audio data from the audio hardware for recording into a direct buffer.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#read(java.nio.ByteBuffer,%20int)>
pub fn[T : @JavaNio.IsByteBuffer] AudioRecord::read(
  self : AudioRecord,
  audio_buffer : T,
  size_in_bytes : Int32,
) -> Int32 {
  let value = m_audio_record__read.invoke_i32_obj_i32(
    self.0,
    audio_buffer.as_byte_buffer().as_jobject(),
    size_in_bytes,
  )
  value
}

///|
let m_audio_record__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"read", b"([BII)I", false,
)

///|
/// Reads audio data from the audio hardware for recording into a byte array.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#read(byte[],%20int,%20int)>
pub fn AudioRecord::read_array_byte_int_int(
  self : AudioRecord,
  audio_data : @JniRuntime.JByteArray,
  offset_in_bytes : Int32,
  size_in_bytes : Int32,
) -> Int32 {
  let args = m_audio_record__read_array_byte_int_int.borrow_args(3)
  let held0 = audio_data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset_in_bytes)
  args.set_i32(2, size_in_bytes)
  let value = m_audio_record__read_array_byte_int_int.invoke_i32(self.0, args)
  m_audio_record__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_record__read_array_byte_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"read", b"([BIII)I", false,
)

///|
/// Reads audio data from the audio hardware for recording into a byte array.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#read(byte[],%20int,%20int,%20int)>
pub fn AudioRecord::read_array_byte_int_int_int(
  self : AudioRecord,
  audio_data : @JniRuntime.JByteArray,
  offset_in_bytes : Int32,
  size_in_bytes : Int32,
  read_mode : Int32,
) -> Int32 {
  let args = m_audio_record__read_array_byte_int_int_int.borrow_args(4)
  let held0 = audio_data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset_in_bytes)
  args.set_i32(2, size_in_bytes)
  args.set_i32(3, read_mode)
  let value = m_audio_record__read_array_byte_int_int_int.invoke_i32(
    self.0,
    args,
  )
  m_audio_record__read_array_byte_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_record__read_array_float_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"read", b"([FIII)I", false,
)

///|
/// Reads audio data from the audio hardware for recording into a float array.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#read(float[],%20int,%20int,%20int)>
pub fn AudioRecord::read_array_float_int_int_int(
  self : AudioRecord,
  audio_data : @JniRuntime.JFloatArray,
  offset_in_floats : Int32,
  size_in_floats : Int32,
  read_mode : Int32,
) -> Int32 {
  let args = m_audio_record__read_array_float_int_int_int.borrow_args(4)
  let held0 = audio_data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset_in_floats)
  args.set_i32(2, size_in_floats)
  args.set_i32(3, read_mode)
  let value = m_audio_record__read_array_float_int_int_int.invoke_i32(
    self.0,
    args,
  )
  m_audio_record__read_array_float_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_record__read_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"read", b"([SII)I", false,
)

///|
/// Reads audio data from the audio hardware for recording into a short array.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#read(short[],%20int,%20int)>
pub fn AudioRecord::read_array_short_int_int(
  self : AudioRecord,
  audio_data : @JniRuntime.JShortArray,
  offset_in_shorts : Int32,
  size_in_shorts : Int32,
) -> Int32 {
  let args = m_audio_record__read_array_short_int_int.borrow_args(3)
  let held0 = audio_data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset_in_shorts)
  args.set_i32(2, size_in_shorts)
  let value = m_audio_record__read_array_short_int_int.invoke_i32(self.0, args)
  m_audio_record__read_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_record__read_array_short_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"read", b"([SIII)I", false,
)

///|
/// Reads audio data from the audio hardware for recording into a short array.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#read(short[],%20int,%20int,%20int)>
pub fn AudioRecord::read_array_short_int_int_int(
  self : AudioRecord,
  audio_data : @JniRuntime.JShortArray,
  offset_in_shorts : Int32,
  size_in_shorts : Int32,
  read_mode : Int32,
) -> Int32 {
  let args = m_audio_record__read_array_short_int_int_int.borrow_args(4)
  let held0 = audio_data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset_in_shorts)
  args.set_i32(2, size_in_shorts)
  args.set_i32(3, read_mode)
  let value = m_audio_record__read_array_short_int_int_int.invoke_i32(
    self.0,
    args,
  )
  m_audio_record__read_array_short_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_record__read_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"read", b"(Ljava/nio/ByteBuffer;II)I", false,
)

///|
/// Reads audio data from the audio hardware for recording into a direct buffer.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#read(java.nio.ByteBuffer,%20int,%20int)>
pub fn[T : @JavaNio.IsByteBuffer] AudioRecord::read_int(
  self : AudioRecord,
  audio_buffer : T,
  size_in_bytes : Int32,
  read_mode : Int32,
) -> Int32 {
  let args = m_audio_record__read_int.borrow_args(3)
  let held0 = audio_buffer.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, size_in_bytes)
  args.set_i32(2, read_mode)
  let value = m_audio_record__read_int.invoke_i32(self.0, args)
  m_audio_record__read_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_record__recording_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getRecordingState", b"()I", false,
)

///|
/// Returns the recording state of the AudioRecord instance.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getRecordingState()>
pub fn AudioRecord::recording_state(self : AudioRecord) -> Int32 {
  let value = m_audio_record__recording_state.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__register_audio_recording_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"registerAudioRecordingCallback", b"(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$AudioRecordingCallback;)V",
  false,
)

///|
/// Register a callback to be notified of audio capture changes via a `AudioManager.AudioRecordingCallback`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#registerAudioRecordingCallback(java.util.concurrent.Executor,%20android.media.AudioManager.AudioRecordingCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsAudioManager_AudioRecordingCallback,
] AudioRecord::register_audio_recording_callback(
  self : AudioRecord,
  executor : T0,
  cb : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_record__register_audio_recording_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    cb.as_audio_manager_audio_recording_callback().as_jobject(),
  )
}

///|
pub fn AudioRecord::register_audio_recording_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_record__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"release", b"()V", false,
)

///|
/// Releases the native AudioRecord resources.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#release()>
pub fn AudioRecord::release(self : AudioRecord) -> Unit {
  m_audio_record__release.invoke_void_0(self.0)
}

///|
let m_audio_record__remove_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"removeOnRoutingChangedListener", b"(Landroid/media/AudioRecord$OnRoutingChangedListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#removeOnRoutingChangedListener(android.media.AudioRecord.OnRoutingChangedListener)>
pub fn[T : IsAudioRecord_OnRoutingChangedListener] AudioRecord::remove_on_routing_changed_listener(
  self : AudioRecord,
  listener : T,
) -> Unit {
  m_audio_record__remove_on_routing_changed_listener.invoke_void_obj(
    self.0,
    listener.as_audio_record_on_routing_changed_listener().as_jobject(),
  )
}

///|
let m_audio_record__remove_on_routing_changed_listener_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"removeOnRoutingChangedListener", b"(Landroid/media/AudioRouting$OnRoutingChangedListener;)V",
  false,
)

///|
/// Removes an `AudioRouting.OnRoutingChangedListener` which has been previously added to receive rerouting notifications.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#removeOnRoutingChangedListener(android.media.AudioRouting.OnRoutingChangedListener)>
pub fn[T : IsAudioRouting_OnRoutingChangedListener] AudioRecord::remove_on_routing_changed_listener_on_routing_changed_listener(
  self : AudioRecord,
  listener : T,
) -> Unit {
  m_audio_record__remove_on_routing_changed_listener_on_routing_changed_listener.invoke_void_obj(
    self.0,
    listener.as_audio_routing_on_routing_changed_listener().as_jobject(),
  )
}

///|
let m_audio_record__routed_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getRoutedDevice", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns an `AudioDeviceInfo` identifying the current routing of this AudioRecord.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getRoutedDevice()>
pub fn AudioRecord::routed_device(self : AudioRecord) -> AudioDeviceInfo? {
  let value = m_audio_record__routed_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
let m_audio_record__sample_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getSampleRate", b"()I", false,
)

///|
/// Returns the configured audio sink sample rate in Hz.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getSampleRate()>
pub fn AudioRecord::sample_rate(self : AudioRecord) -> Int32 {
  let value = m_audio_record__sample_rate.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__set_log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"setLogSessionId", b"(Landroid/media/metrics/LogSessionId;)V",
  false,
)

///|
/// Sets a `LogSessionId` instance to this AudioRecord for metrics collection.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#setLogSessionId(android.media.metrics.LogSessionId)>
pub fn[T : @AndroidMediaMetrics.IsLogSessionId] AudioRecord::set_log_session_id(
  self : AudioRecord,
  log_session_id : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_audio_record__set_log_session_id.invoke_void_obj(
    self.0,
    log_session_id.as_log_session_id().as_jobject(),
  )
}

///|
pub fn AudioRecord::set_log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_record__set_notification_marker_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"setNotificationMarkerPosition", b"(I)I", false,
)

///|
/// Sets the marker position at which the listener is called, if set with `#setRecordPositionUpdateListener(OnRecordPositionUpdateListener)` or `#setRecordPositionUpdateListener(OnRecordPositionUpdateListener, Handler)`.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#setNotificationMarkerPosition(int)>
pub fn AudioRecord::set_notification_marker_position(
  self : AudioRecord,
  marker_in_frames : Int32,
) -> Int32 {
  let value = m_audio_record__set_notification_marker_position.invoke_i32_i32(
    self.0,
    marker_in_frames,
  )
  value
}

///|
let m_audio_record__set_position_notification_period : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"setPositionNotificationPeriod", b"(I)I", false,
)

///|
/// Sets the period at which the listener is called, if set with `#setRecordPositionUpdateListener(OnRecordPositionUpdateListener)` or `#setRecordPositionUpdateListener(OnRecordPositionUpdateListener, Handler)`.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#setPositionNotificationPeriod(int)>
pub fn AudioRecord::set_position_notification_period(
  self : AudioRecord,
  period_in_frames : Int32,
) -> Int32 {
  let value = m_audio_record__set_position_notification_period.invoke_i32_i32(
    self.0,
    period_in_frames,
  )
  value
}

///|
let m_audio_record__set_preferred_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"setPreferredDevice", b"(Landroid/media/AudioDeviceInfo;)Z",
  false,
)

///|
/// Specifies an audio device (via an `AudioDeviceInfo` object) to route the input to this AudioRecord.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#setPreferredDevice(android.media.AudioDeviceInfo)>
pub fn[T : IsAudioDeviceInfo] AudioRecord::set_preferred_device(
  self : AudioRecord,
  device_info : T,
) -> Bool {
  let value = m_audio_record__set_preferred_device.invoke_bool_obj(
    self.0,
    device_info.as_audio_device_info().as_jobject(),
  )
  value
}

///|
let m_audio_record__set_preferred_microphone_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"setPreferredMicrophoneDirection", b"(I)Z", false,
)

///|
/// Specifies the logical microphone (for processing).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#setPreferredMicrophoneDirection(int)>
pub fn AudioRecord::set_preferred_microphone_direction(
  self : AudioRecord,
  direction : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_record__set_preferred_microphone_direction.invoke_bool_i32(
    self.0,
    direction,
  )
  value
}

///|
pub fn AudioRecord::set_preferred_microphone_direction_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_record__set_preferred_microphone_field_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"setPreferredMicrophoneFieldDimension", b"(F)Z",
  false,
)

///|
/// Specifies the zoom factor (i.e.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#setPreferredMicrophoneFieldDimension(float)>
pub fn AudioRecord::set_preferred_microphone_field_dimension(
  self : AudioRecord,
  zoom : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_audio_record__set_preferred_microphone_field_dimension.borrow_args(
    1,
  )
  args.set_f32(0, zoom)
  let value = m_audio_record__set_preferred_microphone_field_dimension.invoke_bool(
    self.0,
    args,
  )
  m_audio_record__set_preferred_microphone_field_dimension.release_args()
  value
}

///|
pub fn AudioRecord::set_preferred_microphone_field_dimension_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_record__set_record_position_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"setRecordPositionUpdateListener", b"(Landroid/media/AudioRecord$OnRecordPositionUpdateListener;)V",
  false,
)

///|
/// Sets the listener the AudioRecord notifies when a previously set marker is reached or for each periodic record head position update.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#setRecordPositionUpdateListener(android.media.AudioRecord.OnRecordPositionUpdateListener)>
pub fn[T : IsAudioRecord_OnRecordPositionUpdateListener] AudioRecord::set_record_position_update_listener(
  self : AudioRecord,
  listener : T,
) -> Unit {
  m_audio_record__set_record_position_update_listener.invoke_void_obj(
    self.0,
    listener.as_audio_record_on_record_position_update_listener().as_jobject(),
  )
}

///|
let m_audio_record__set_record_position_update_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"setRecordPositionUpdateListener", b"(Landroid/media/AudioRecord$OnRecordPositionUpdateListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Sets the listener the AudioRecord notifies when a previously set marker is reached or for each periodic record head position update.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#setRecordPositionUpdateListener(android.media.AudioRecord.OnRecordPositionUpdateListener,%20android.os.Handler)>
pub fn[
  T0 : IsAudioRecord_OnRecordPositionUpdateListener,
  T1 : @AndroidOs.IsHandler,
] AudioRecord::set_record_position_update_listener_handler(
  self : AudioRecord,
  listener : T0,
  handler : T1,
) -> Unit {
  m_audio_record__set_record_position_update_listener_handler.invoke_void_obj_obj(
    self.0,
    listener.as_audio_record_on_record_position_update_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_audio_record__start_recording : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"startRecording", b"()V", false,
)

///|
/// Starts recording from the AudioRecord instance.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#startRecording()>
pub fn AudioRecord::start_recording(self : AudioRecord) -> Unit {
  m_audio_record__start_recording.invoke_void_0(self.0)
}

///|
let m_audio_record__start_recording_media_sync_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"startRecording", b"(Landroid/media/MediaSyncEvent;)V",
  false,
)

///|
/// Starts recording from the AudioRecord instance when the specified synchronization event occurs on the specified audio session.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#startRecording(android.media.MediaSyncEvent)>
pub fn[T : IsMediaSyncEvent] AudioRecord::start_recording_media_sync_event(
  self : AudioRecord,
  sync_event : T,
) -> Unit {
  m_audio_record__start_recording_media_sync_event.invoke_void_obj(
    self.0,
    sync_event.as_media_sync_event().as_jobject(),
  )
}

///|
let m_audio_record__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"getState", b"()I", false,
)

///|
/// Returns the state of the AudioRecord instance.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#getState()>
pub fn AudioRecord::state(self : AudioRecord) -> Int32 {
  let value = m_audio_record__state.invoke_i32_0(self.0)
  value
}

///|
let m_audio_record__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"stop", b"()V", false,
)

///|
/// Stops recording.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#stop()>
pub fn AudioRecord::stop(self : AudioRecord) -> Unit {
  m_audio_record__stop.invoke_void_0(self.0)
}

///|
let m_audio_record__unregister_audio_recording_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord", b"unregisterAudioRecordingCallback", b"(Landroid/media/AudioManager$AudioRecordingCallback;)V",
  false,
)

///|
/// Unregister an audio recording callback previously registered with `#registerAudioRecordingCallback(Executor, AudioManager.AudioRecordingCallback)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord#unregisterAudioRecordingCallback(android.media.AudioManager.AudioRecordingCallback)>
pub fn[T : IsAudioManager_AudioRecordingCallback] AudioRecord::unregister_audio_recording_callback(
  self : AudioRecord,
  cb : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_record__unregister_audio_recording_callback.invoke_void_obj(
    self.0,
    cb.as_audio_manager_audio_recording_callback().as_jobject(),
  )
}

///|
pub fn AudioRecord::unregister_audio_recording_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioRecord::cast(obj : T) -> AudioRecord? {
  @JniRuntime.cast(obj.as_jobject())
}

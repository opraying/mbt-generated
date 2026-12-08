///|
/// AudioManager provides access to volume and ringer mode control.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager>
/// java: android.media.AudioManager
pub struct AudioManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioManager with fn from_jobject(obj) {
  AudioManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioManager with fn static_class_name() {
  Some(b"android/media/AudioManager")
}

///|
pub impl Eq for AudioManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioManager with Eq::{equal, not_equal}

///|
pub extend AudioManager with Hash::{hash_combine, hash}

///|
pub extend AudioManager with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioManager with fn to_repr(self) {
  @debug.Repr::opaque_("AudioManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AudioManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioManager {
  fn as_audio_manager(Self) -> AudioManager
}

///|
pub impl IsAudioManager for AudioManager with fn as_audio_manager(self) {
  self
}

///|
pub extend AudioManager with IsAudioManager::{as_audio_manager}

///|
pub impl @JavaLang.IsObject for AudioManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ACTION_AUDIO_BECOMING_NOISY>
pub const AudioManager_ACTION_AUDIO_BECOMING_NOISY : String = "android.media.AUDIO_BECOMING_NOISY"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ACTION_HDMI_AUDIO_PLUG>
pub const AudioManager_ACTION_HDMI_AUDIO_PLUG : String = "android.media.action.HDMI_AUDIO_PLUG"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ACTION_HEADSET_PLUG>
pub const AudioManager_ACTION_HEADSET_PLUG : String = "android.intent.action.HEADSET_PLUG"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ACTION_MICROPHONE_MUTE_CHANGED>
pub const AudioManager_ACTION_MICROPHONE_MUTE_CHANGED : String = "android.media.action.MICROPHONE_MUTE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ACTION_SCO_AUDIO_STATE_CHANGED>
pub const AudioManager_ACTION_SCO_AUDIO_STATE_CHANGED : String = "android.media.SCO_AUDIO_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ACTION_SCO_AUDIO_STATE_UPDATED>
pub const AudioManager_ACTION_SCO_AUDIO_STATE_UPDATED : String = "android.media.ACTION_SCO_AUDIO_STATE_UPDATED"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ACTION_SPEAKERPHONE_STATE_CHANGED>
pub const AudioManager_ACTION_SPEAKERPHONE_STATE_CHANGED : String = "android.media.action.SPEAKERPHONE_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ADJUST_LOWER>
pub const AudioManager_ADJUST_LOWER : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ADJUST_MUTE>
pub const AudioManager_ADJUST_MUTE : Int32 = -100

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ADJUST_RAISE>
pub const AudioManager_ADJUST_RAISE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ADJUST_SAME>
pub const AudioManager_ADJUST_SAME : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ADJUST_TOGGLE_MUTE>
pub const AudioManager_ADJUST_TOGGLE_MUTE : Int32 = 101

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ADJUST_UNMUTE>
pub const AudioManager_ADJUST_UNMUTE : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_GAIN>
pub const AudioManager_AUDIOFOCUS_GAIN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_GAIN_TRANSIENT>
pub const AudioManager_AUDIOFOCUS_GAIN_TRANSIENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_GAIN_TRANSIENT_EXCLUSIVE>
pub const AudioManager_AUDIOFOCUS_GAIN_TRANSIENT_EXCLUSIVE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK>
pub const AudioManager_AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_LOSS>
pub const AudioManager_AUDIOFOCUS_LOSS : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_LOSS_TRANSIENT>
pub const AudioManager_AUDIOFOCUS_LOSS_TRANSIENT : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_LOSS_TRANSIENT_CAN_DUCK>
pub const AudioManager_AUDIOFOCUS_LOSS_TRANSIENT_CAN_DUCK : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_NONE>
pub const AudioManager_AUDIOFOCUS_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_REQUEST_DELAYED>
pub const AudioManager_AUDIOFOCUS_REQUEST_DELAYED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_REQUEST_FAILED>
pub const AudioManager_AUDIOFOCUS_REQUEST_FAILED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIOFOCUS_REQUEST_GRANTED>
pub const AudioManager_AUDIOFOCUS_REQUEST_GRANTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#AUDIO_SESSION_ID_GENERATE>
pub const AudioManager_AUDIO_SESSION_ID_GENERATE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#DIRECT_PLAYBACK_BITSTREAM_SUPPORTED>
pub const AudioManager_DIRECT_PLAYBACK_BITSTREAM_SUPPORTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#DIRECT_PLAYBACK_NOT_SUPPORTED>
pub const AudioManager_DIRECT_PLAYBACK_NOT_SUPPORTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#DIRECT_PLAYBACK_OFFLOAD_GAPLESS_SUPPORTED>
pub const AudioManager_DIRECT_PLAYBACK_OFFLOAD_GAPLESS_SUPPORTED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#DIRECT_PLAYBACK_OFFLOAD_SUPPORTED>
pub const AudioManager_DIRECT_PLAYBACK_OFFLOAD_SUPPORTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ENCODED_SURROUND_OUTPUT_ALWAYS>
pub const AudioManager_ENCODED_SURROUND_OUTPUT_ALWAYS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ENCODED_SURROUND_OUTPUT_AUTO>
pub const AudioManager_ENCODED_SURROUND_OUTPUT_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ENCODED_SURROUND_OUTPUT_MANUAL>
pub const AudioManager_ENCODED_SURROUND_OUTPUT_MANUAL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ENCODED_SURROUND_OUTPUT_NEVER>
pub const AudioManager_ENCODED_SURROUND_OUTPUT_NEVER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ENCODED_SURROUND_OUTPUT_UNKNOWN>
pub const AudioManager_ENCODED_SURROUND_OUTPUT_UNKNOWN : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ERROR>
pub const AudioManager_ERROR : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ERROR_DEAD_OBJECT>
pub const AudioManager_ERROR_DEAD_OBJECT : Int32 = -6

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#EXTRA_AUDIO_PLUG_STATE>
pub const AudioManager_EXTRA_AUDIO_PLUG_STATE : String = "android.media.extra.AUDIO_PLUG_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#EXTRA_ENCODINGS>
pub const AudioManager_EXTRA_ENCODINGS : String = "android.media.extra.ENCODINGS"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#EXTRA_MAX_CHANNEL_COUNT>
pub const AudioManager_EXTRA_MAX_CHANNEL_COUNT : String = "android.media.extra.MAX_CHANNEL_COUNT"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#EXTRA_RINGER_MODE>
pub const AudioManager_EXTRA_RINGER_MODE : String = "android.media.EXTRA_RINGER_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#EXTRA_SCO_AUDIO_PREVIOUS_STATE>
pub const AudioManager_EXTRA_SCO_AUDIO_PREVIOUS_STATE : String = "android.media.extra.SCO_AUDIO_PREVIOUS_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#EXTRA_SCO_AUDIO_STATE>
pub const AudioManager_EXTRA_SCO_AUDIO_STATE : String = "android.media.extra.SCO_AUDIO_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#EXTRA_VIBRATE_SETTING>
pub const AudioManager_EXTRA_VIBRATE_SETTING : String = "android.media.EXTRA_VIBRATE_SETTING"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#EXTRA_VIBRATE_TYPE>
pub const AudioManager_EXTRA_VIBRATE_TYPE : String = "android.media.EXTRA_VIBRATE_TYPE"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FLAG_ALLOW_RINGER_MODES>
pub const AudioManager_FLAG_ALLOW_RINGER_MODES : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FLAG_PLAY_SOUND>
pub const AudioManager_FLAG_PLAY_SOUND : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FLAG_REMOVE_SOUND_AND_VIBRATE>
pub const AudioManager_FLAG_REMOVE_SOUND_AND_VIBRATE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FLAG_SHOW_UI>
pub const AudioManager_FLAG_SHOW_UI : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FLAG_VIBRATE>
pub const AudioManager_FLAG_VIBRATE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_BACK>
pub const AudioManager_FX_BACK : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_FOCUS_NAVIGATION_DOWN>
pub const AudioManager_FX_FOCUS_NAVIGATION_DOWN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_FOCUS_NAVIGATION_LEFT>
pub const AudioManager_FX_FOCUS_NAVIGATION_LEFT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_FOCUS_NAVIGATION_RIGHT>
pub const AudioManager_FX_FOCUS_NAVIGATION_RIGHT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_FOCUS_NAVIGATION_UP>
pub const AudioManager_FX_FOCUS_NAVIGATION_UP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_KEYPRESS_DELETE>
pub const AudioManager_FX_KEYPRESS_DELETE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_KEYPRESS_INVALID>
pub const AudioManager_FX_KEYPRESS_INVALID : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_KEYPRESS_RETURN>
pub const AudioManager_FX_KEYPRESS_RETURN : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_KEYPRESS_SPACEBAR>
pub const AudioManager_FX_KEYPRESS_SPACEBAR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_KEYPRESS_STANDARD>
pub const AudioManager_FX_KEYPRESS_STANDARD : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#FX_KEY_CLICK>
pub const AudioManager_FX_KEY_CLICK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#GET_DEVICES_ALL>
pub const AudioManager_GET_DEVICES_ALL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#GET_DEVICES_INPUTS>
pub const AudioManager_GET_DEVICES_INPUTS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#GET_DEVICES_OUTPUTS>
pub const AudioManager_GET_DEVICES_OUTPUTS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#MODE_CALL_REDIRECT>
pub const AudioManager_MODE_CALL_REDIRECT : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#MODE_CALL_SCREENING>
pub const AudioManager_MODE_CALL_SCREENING : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#MODE_COMMUNICATION_REDIRECT>
pub const AudioManager_MODE_COMMUNICATION_REDIRECT : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#MODE_CURRENT>
pub const AudioManager_MODE_CURRENT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#MODE_INVALID>
pub const AudioManager_MODE_INVALID : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#MODE_IN_CALL>
pub const AudioManager_MODE_IN_CALL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#MODE_IN_COMMUNICATION>
pub const AudioManager_MODE_IN_COMMUNICATION : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#MODE_NORMAL>
pub const AudioManager_MODE_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#MODE_RINGTONE>
pub const AudioManager_MODE_RINGTONE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#NUM_STREAMS>
pub const AudioManager_NUM_STREAMS : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#PLAYBACK_OFFLOAD_GAPLESS_SUPPORTED>
pub const AudioManager_PLAYBACK_OFFLOAD_GAPLESS_SUPPORTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#PLAYBACK_OFFLOAD_NOT_SUPPORTED>
pub const AudioManager_PLAYBACK_OFFLOAD_NOT_SUPPORTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#PLAYBACK_OFFLOAD_SUPPORTED>
pub const AudioManager_PLAYBACK_OFFLOAD_SUPPORTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#PROPERTY_OUTPUT_FRAMES_PER_BUFFER>
pub const AudioManager_PROPERTY_OUTPUT_FRAMES_PER_BUFFER : String = "android.media.property.OUTPUT_FRAMES_PER_BUFFER"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#PROPERTY_OUTPUT_SAMPLE_RATE>
pub const AudioManager_PROPERTY_OUTPUT_SAMPLE_RATE : String = "android.media.property.OUTPUT_SAMPLE_RATE"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#PROPERTY_SUPPORT_AUDIO_SOURCE_UNPROCESSED>
pub const AudioManager_PROPERTY_SUPPORT_AUDIO_SOURCE_UNPROCESSED : String = "android.media.property.SUPPORT_AUDIO_SOURCE_UNPROCESSED"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#PROPERTY_SUPPORT_MIC_NEAR_ULTRASOUND>
pub const AudioManager_PROPERTY_SUPPORT_MIC_NEAR_ULTRASOUND : String = "android.media.property.SUPPORT_MIC_NEAR_ULTRASOUND"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#PROPERTY_SUPPORT_SPEAKER_NEAR_ULTRASOUND>
pub const AudioManager_PROPERTY_SUPPORT_SPEAKER_NEAR_ULTRASOUND : String = "android.media.property.SUPPORT_SPEAKER_NEAR_ULTRASOUND"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#RINGER_MODE_CHANGED_ACTION>
pub const AudioManager_RINGER_MODE_CHANGED_ACTION : String = "android.media.RINGER_MODE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#RINGER_MODE_NORMAL>
pub const AudioManager_RINGER_MODE_NORMAL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#RINGER_MODE_SILENT>
pub const AudioManager_RINGER_MODE_SILENT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#RINGER_MODE_VIBRATE>
pub const AudioManager_RINGER_MODE_VIBRATE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ROUTE_ALL>
pub const AudioManager_ROUTE_ALL : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ROUTE_BLUETOOTH>
pub const AudioManager_ROUTE_BLUETOOTH : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ROUTE_BLUETOOTH_A2DP>
pub const AudioManager_ROUTE_BLUETOOTH_A2DP : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ROUTE_BLUETOOTH_SCO>
pub const AudioManager_ROUTE_BLUETOOTH_SCO : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ROUTE_EARPIECE>
pub const AudioManager_ROUTE_EARPIECE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ROUTE_HEADSET>
pub const AudioManager_ROUTE_HEADSET : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#ROUTE_SPEAKER>
pub const AudioManager_ROUTE_SPEAKER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#SCO_AUDIO_STATE_CONNECTED>
pub const AudioManager_SCO_AUDIO_STATE_CONNECTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#SCO_AUDIO_STATE_CONNECTING>
pub const AudioManager_SCO_AUDIO_STATE_CONNECTING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#SCO_AUDIO_STATE_DISCONNECTED>
pub const AudioManager_SCO_AUDIO_STATE_DISCONNECTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#SCO_AUDIO_STATE_ERROR>
pub const AudioManager_SCO_AUDIO_STATE_ERROR : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#STREAM_ACCESSIBILITY>
pub const AudioManager_STREAM_ACCESSIBILITY : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#STREAM_ALARM>
pub const AudioManager_STREAM_ALARM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#STREAM_DTMF>
pub const AudioManager_STREAM_DTMF : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#STREAM_MUSIC>
pub const AudioManager_STREAM_MUSIC : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#STREAM_NOTIFICATION>
pub const AudioManager_STREAM_NOTIFICATION : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#STREAM_RING>
pub const AudioManager_STREAM_RING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#STREAM_SYSTEM>
pub const AudioManager_STREAM_SYSTEM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#STREAM_VOICE_CALL>
pub const AudioManager_STREAM_VOICE_CALL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#USE_DEFAULT_STREAM_TYPE>
pub const AudioManager_USE_DEFAULT_STREAM_TYPE : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#VIBRATE_SETTING_CHANGED_ACTION>
pub const AudioManager_VIBRATE_SETTING_CHANGED_ACTION : String = "android.media.VIBRATE_SETTING_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#VIBRATE_SETTING_OFF>
pub const AudioManager_VIBRATE_SETTING_OFF : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#VIBRATE_SETTING_ON>
pub const AudioManager_VIBRATE_SETTING_ON : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#VIBRATE_SETTING_ONLY_SILENT>
pub const AudioManager_VIBRATE_SETTING_ONLY_SILENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#VIBRATE_TYPE_NOTIFICATION>
pub const AudioManager_VIBRATE_TYPE_NOTIFICATION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#VIBRATE_TYPE_RINGER>
pub const AudioManager_VIBRATE_TYPE_RINGER : Int32 = 0

///|
let m_audio_manager__abandon_audio_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"abandonAudioFocus", b"(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I",
  false,
)

///|
/// Abandon audio focus.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#abandonAudioFocus(android.media.AudioManager.OnAudioFocusChangeListener)>
pub fn[T : IsAudioManager_OnAudioFocusChangeListener] AudioManager::abandon_audio_focus(
  self : AudioManager,
  l : T,
) -> Int32 {
  let value = m_audio_manager__abandon_audio_focus.invoke_i32_obj(
    self.0,
    l.as_audio_manager_on_audio_focus_change_listener().as_jobject(),
  )
  value
}

///|
let m_audio_manager__abandon_audio_focus_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"abandonAudioFocusRequest", b"(Landroid/media/AudioFocusRequest;)I",
  false,
)

///|
/// Abandon audio focus.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#abandonAudioFocusRequest(android.media.AudioFocusRequest)>
pub fn[T : IsAudioFocusRequest] AudioManager::abandon_audio_focus_request(
  self : AudioManager,
  focus_request : T,
) -> Int32 {
  let value = m_audio_manager__abandon_audio_focus_request.invoke_i32_obj(
    self.0,
    focus_request.as_audio_focus_request().as_jobject(),
  )
  value
}

///|
let m_audio_manager__active_playback_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getActivePlaybackConfigurations", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the current active audio playback configurations of the device
/// signature: ()Ljava/util/List<Landroid/media/AudioPlaybackConfiguration;>;
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getActivePlaybackConfigurations()>
pub fn AudioManager::active_playback_configurations(
  self : AudioManager,
) -> @JavaUtil.List[AudioPlaybackConfiguration] {
  let value = m_audio_manager__active_playback_configurations.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_audio_manager__active_recording_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getActiveRecordingConfigurations", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the current active audio recording configurations of the device.
/// signature: ()Ljava/util/List<Landroid/media/AudioRecordingConfiguration;>;
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getActiveRecordingConfigurations()>
pub fn AudioManager::active_recording_configurations(
  self : AudioManager,
) -> @JavaUtil.List[AudioRecordingConfiguration] {
  let value = m_audio_manager__active_recording_configurations.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_audio_manager__add_on_communication_device_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"addOnCommunicationDeviceChangedListener", b"(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;)V",
  false,
)

///|
/// Adds a listener for being notified of changes to the communication audio device.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#addOnCommunicationDeviceChangedListener(java.util.concurrent.Executor,%20android.media.AudioManager.OnCommunicationDeviceChangedListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsAudioManager_OnCommunicationDeviceChangedListener,
] AudioManager::add_on_communication_device_changed_listener(
  self : AudioManager,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_audio_manager__add_on_communication_device_changed_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener
    .as_audio_manager_on_communication_device_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn AudioManager::add_on_communication_device_changed_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__add_on_mode_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"addOnModeChangedListener", b"(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$OnModeChangedListener;)V",
  false,
)

///|
/// Adds a listener to be notified of changes to the audio mode.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#addOnModeChangedListener(java.util.concurrent.Executor,%20android.media.AudioManager.OnModeChangedListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsAudioManager_OnModeChangedListener,
] AudioManager::add_on_mode_changed_listener(
  self : AudioManager,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_audio_manager__add_on_mode_changed_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_audio_manager_on_mode_changed_listener().as_jobject(),
  )
}

///|
pub fn AudioManager::add_on_mode_changed_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__add_on_preferred_mixer_attributes_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"addOnPreferredMixerAttributesChangedListener",
  b"(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$OnPreferredMixerAttributesChangedListener;)V",
  false,
)

///|
/// Adds a listener for being notified of changes to the preferred mixer attributes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#addOnPreferredMixerAttributesChangedListener(java.util.concurrent.Executor,%20android.media.AudioManager.OnPreferredMixerAttributesChangedListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsAudioManager_OnPreferredMixerAttributesChangedListener,
] AudioManager::add_on_preferred_mixer_attributes_changed_listener(
  self : AudioManager,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_audio_manager__add_on_preferred_mixer_attributes_changed_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener
    .as_audio_manager_on_preferred_mixer_attributes_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn AudioManager::add_on_preferred_mixer_attributes_changed_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_manager__adjust_stream_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"adjustStreamVolume", b"(III)V", false,
)

///|
/// Adjusts the volume of a particular stream by one step in a direction.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#adjustStreamVolume(int,%20int,%20int)>
pub fn AudioManager::adjust_stream_volume(
  self : AudioManager,
  stream_type : Int32,
  direction : Int32,
  flags : Int32,
) -> Unit {
  let args = m_audio_manager__adjust_stream_volume.borrow_args(3)
  args.set_i32(0, stream_type)
  args.set_i32(1, direction)
  args.set_i32(2, flags)
  m_audio_manager__adjust_stream_volume.invoke_void(self.0, args)
  m_audio_manager__adjust_stream_volume.release_args()
}

///|
let m_audio_manager__adjust_suggested_stream_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"adjustSuggestedStreamVolume", b"(III)V", false,
)

///|
/// Adjusts the volume of the most relevant stream, or the given fallback stream.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#adjustSuggestedStreamVolume(int,%20int,%20int)>
pub fn AudioManager::adjust_suggested_stream_volume(
  self : AudioManager,
  direction : Int32,
  suggested_stream_type : Int32,
  flags : Int32,
) -> Unit {
  let args = m_audio_manager__adjust_suggested_stream_volume.borrow_args(3)
  args.set_i32(0, direction)
  args.set_i32(1, suggested_stream_type)
  args.set_i32(2, flags)
  m_audio_manager__adjust_suggested_stream_volume.invoke_void(self.0, args)
  m_audio_manager__adjust_suggested_stream_volume.release_args()
}

///|
let m_audio_manager__adjust_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"adjustVolume", b"(II)V", false,
)

///|
/// Adjusts the volume of the most relevant stream.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#adjustVolume(int,%20int)>
pub fn AudioManager::adjust_volume(
  self : AudioManager,
  direction : Int32,
  flags : Int32,
) -> Unit {
  m_audio_manager__adjust_volume.invoke_void_i32_i32(self.0, direction, flags)
}

///|
let m_audio_manager__adjust_volume_group_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"adjustVolumeGroupVolume", b"(III)V", false,
)

///|
/// Adjusts the volume of a particular group associated to given id by one step in a direction.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#adjustVolumeGroupVolume(int,%20int,%20int)>
pub fn AudioManager::adjust_volume_group_volume(
  self : AudioManager,
  group_id : Int32,
  direction : Int32,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_audio_manager__adjust_volume_group_volume.borrow_args(3)
  args.set_i32(0, group_id)
  args.set_i32(1, direction)
  args.set_i32(2, flags)
  m_audio_manager__adjust_volume_group_volume.invoke_void(self.0, args)
  m_audio_manager__adjust_volume_group_volume.release_args()
}

///|
pub fn AudioManager::adjust_volume_group_volume_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_manager__allowed_capture_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getAllowedCapturePolicy", b"()I", false,
)

///|
/// Return the capture policy.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getAllowedCapturePolicy()>
pub fn AudioManager::allowed_capture_policy(
  self : AudioManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_manager__allowed_capture_policy.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioManager::allowed_capture_policy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_manager__available_communication_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getAvailableCommunicationDevices", b"()Ljava/util/List;",
  false,
)

///|
/// Returns a list of audio devices that can be selected for communication use cases via `#setCommunicationDevice(AudioDeviceInfo)`.
/// signature: ()Ljava/util/List<Landroid/media/AudioDeviceInfo;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getAvailableCommunicationDevices()>
pub fn AudioManager::available_communication_devices(
  self : AudioManager,
) -> @JavaUtil.List[AudioDeviceInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_manager__available_communication_devices.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AudioManager::available_communication_devices_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__clear_communication_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"clearCommunicationDevice", b"()V", false,
)

///|
/// Cancels previous communication device selection made with `#setCommunicationDevice(AudioDeviceInfo)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#clearCommunicationDevice()>
pub fn AudioManager::clear_communication_device(
  self : AudioManager,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_audio_manager__clear_communication_device.invoke_void_0(self.0)
}

///|
pub fn AudioManager::clear_communication_device_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__clear_preferred_mixer_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"clearPreferredMixerAttributes", b"(Landroid/media/AudioAttributes;Landroid/media/AudioDeviceInfo;)Z",
  false,
)

///|
/// Clears the current preferred mixer attributes that were previously set via `#setPreferredMixerAttributes(AudioAttributes, AudioDeviceInfo, AudioMixerAttributes)`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#clearPreferredMixerAttributes(android.media.AudioAttributes,%20android.media.AudioDeviceInfo)>
pub fn[T0 : IsAudioAttributes, T1 : IsAudioDeviceInfo] AudioManager::clear_preferred_mixer_attributes(
  self : AudioManager,
  attributes : T0,
  device : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_audio_manager__clear_preferred_mixer_attributes.borrow_args(2)
  let held0 = attributes.as_audio_attributes().as_jobject()
  args.set_obj(0, held0)
  let held1 = device.as_audio_device_info().as_jobject()
  args.set_obj(1, held1)
  let value = m_audio_manager__clear_preferred_mixer_attributes.invoke_bool(
    self.0,
    args,
  )
  m_audio_manager__clear_preferred_mixer_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn AudioManager::clear_preferred_mixer_attributes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_manager__communication_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getCommunicationDevice", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns currently selected audio device for communication.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getCommunicationDevice()>
pub fn AudioManager::communication_device(
  self : AudioManager,
) -> AudioDeviceInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_manager__communication_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
pub fn AudioManager::communication_device_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__dispatch_media_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"dispatchMediaKeyEvent", b"(Landroid/view/KeyEvent;)V",
  false,
)

///|
/// Sends a simulated key event for a media button.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#dispatchMediaKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AudioManager::dispatch_media_key_event(
  self : AudioManager,
  key_event : T,
) -> Unit {
  m_audio_manager__dispatch_media_key_event.invoke_void_obj(
    self.0,
    key_event.as_key_event().as_jobject(),
  )
}

///|
let m_audio_manager__encoded_surround_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getEncodedSurroundMode", b"()I", false,
)

///|
/// Gets the surround sound mode.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getEncodedSurroundMode()>
pub fn AudioManager::encoded_surround_mode(
  self : AudioManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_manager__encoded_surround_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioManager::encoded_surround_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__generate_audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"generateAudioSessionId", b"()I", false,
)

///|
/// Return a new audio session identifier not associated with any player or effect.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#generateAudioSessionId()>
pub fn AudioManager::generate_audio_session_id(self : AudioManager) -> Int32 {
  let value = m_audio_manager__generate_audio_session_id.invoke_i32_0(self.0)
  value
}

///|
let m_audio_manager__get_audio_devices_for_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getAudioDevicesForAttributes", b"(Landroid/media/AudioAttributes;)Ljava/util/List;",
  false,
)

///|
/// Get the audio devices that would be used for the routing of the given audio attributes.
/// signature: (Landroid/media/AudioAttributes;)Ljava/util/List<Landroid/media/AudioDeviceInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getAudioDevicesForAttributes(android.media.AudioAttributes)>
pub fn[T : IsAudioAttributes] AudioManager::get_audio_devices_for_attributes(
  self : AudioManager,
  attributes : T,
) -> @JavaUtil.List[AudioDeviceInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_audio_manager__get_audio_devices_for_attributes.invoke_obj_obj(
    self.0,
    attributes.as_audio_attributes().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AudioManager::get_audio_devices_for_attributes_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_audio_manager__get_audio_hw_sync_for_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getAudioHwSyncForSession", b"(I)I", false,
)

///|
/// Retrieves the Hardware A/V synchronization ID corresponding to the given audio session ID.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getAudioHwSyncForSession(int)>
pub fn AudioManager::get_audio_hw_sync_for_session(
  self : AudioManager,
  session_id : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_manager__get_audio_hw_sync_for_session.invoke_i32_i32(
    self.0,
    session_id,
  )
  value
}

///|
pub fn AudioManager::get_audio_hw_sync_for_session_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__get_devices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getDevices", b"(I)[Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns an array of `AudioDeviceInfo` objects corresponding to the audio devices currently connected to the system and meeting the criteria specified in the flags parameter.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getDevices(int)>
pub fn AudioManager::get_devices(
  self : AudioManager,
  flags : Int32,
) -> @JniRuntime.JObjectArray[AudioDeviceInfo]? {
  let value = m_audio_manager__get_devices.invoke_obj_i32(self.0, flags)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_audio_manager__get_direct_playback_support : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getDirectPlaybackSupport", b"(Landroid/media/AudioFormat;Landroid/media/AudioAttributes;)I",
  true,
)

///|
/// Returns a bitfield representing the different forms of direct playback currently available for a given audio format.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getDirectPlaybackSupport(android.media.AudioFormat,%20android.media.AudioAttributes)>
pub fn[T0 : IsAudioFormat, T1 : IsAudioAttributes] AudioManager::get_direct_playback_support(
  format : T0,
  attributes : T1,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_audio_manager__get_direct_playback_support.borrow_args(2)
  let held0 = format.as_audio_format().as_jobject()
  args.set_obj(0, held0)
  let held1 = attributes.as_audio_attributes().as_jobject()
  args.set_obj(1, held1)
  let value = m_audio_manager__get_direct_playback_support.invoke_static_i32(
    args,
  )
  m_audio_manager__get_direct_playback_support.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn AudioManager::get_direct_playback_support_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_audio_manager__get_direct_profiles_for_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getDirectProfilesForAttributes", b"(Landroid/media/AudioAttributes;)Ljava/util/List;",
  false,
)

///|
/// Returns a list of direct `AudioProfile` that are supported for the specified `AudioAttributes`.
/// signature: (Landroid/media/AudioAttributes;)Ljava/util/List<Landroid/media/AudioProfile;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getDirectProfilesForAttributes(android.media.AudioAttributes)>
pub fn[T : IsAudioAttributes] AudioManager::get_direct_profiles_for_attributes(
  self : AudioManager,
  attributes : T,
) -> @JavaUtil.List[AudioProfile] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_audio_manager__get_direct_profiles_for_attributes.invoke_obj_obj(
    self.0,
    attributes.as_audio_attributes().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AudioManager::get_direct_profiles_for_attributes_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_audio_manager__get_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getParameters", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Gets a variable number of parameter values from audio hardware.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getParameters(java.lang.String)>
pub fn AudioManager::get_parameters(
  self : AudioManager,
  keys : String,
) -> String? {
  let args = m_audio_manager__get_parameters.borrow_args(1)
  args.set_string(0, keys)
  let value = m_audio_manager__get_parameters.invoke_string(self.0, args)
  args.drop_locals()
  m_audio_manager__get_parameters.release_args()
  value
}

///|
let m_audio_manager__get_playback_offload_support : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getPlaybackOffloadSupport", b"(Landroid/media/AudioFormat;Landroid/media/AudioAttributes;)I",
  true,
)

///|
/// Returns whether offloaded playback of an audio format is supported on the device or not and when supported whether gapless transitions are possible or not.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getPlaybackOffloadSupport(android.media.AudioFormat,%20android.media.AudioAttributes)>
pub fn[T0 : IsAudioFormat, T1 : IsAudioAttributes] AudioManager::get_playback_offload_support(
  format : T0,
  attributes : T1,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_audio_manager__get_playback_offload_support.borrow_args(2)
  let held0 = format.as_audio_format().as_jobject()
  args.set_obj(0, held0)
  let held1 = attributes.as_audio_attributes().as_jobject()
  args.set_obj(1, held1)
  let value = m_audio_manager__get_playback_offload_support.invoke_static_i32(
    args,
  )
  m_audio_manager__get_playback_offload_support.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn AudioManager::get_playback_offload_support_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__get_preferred_mixer_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getPreferredMixerAttributes", b"(Landroid/media/AudioAttributes;Landroid/media/AudioDeviceInfo;)Landroid/media/AudioMixerAttributes;",
  false,
)

///|
/// Returns current preferred mixer attributes that is set via `#setPreferredMixerAttributes(AudioAttributes, AudioDeviceInfo, AudioMixerAttributes)`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getPreferredMixerAttributes(android.media.AudioAttributes,%20android.media.AudioDeviceInfo)>
pub fn[T0 : IsAudioAttributes, T1 : IsAudioDeviceInfo] AudioManager::get_preferred_mixer_attributes(
  self : AudioManager,
  attributes : T0,
  device : T1,
) -> AudioMixerAttributes? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_manager__get_preferred_mixer_attributes.invoke_obj_obj_obj(
    self.0,
    attributes.as_audio_attributes().as_jobject(),
    device.as_audio_device_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AudioMixerAttributes::from_jobject(obj))
  }
}

///|
pub fn AudioManager::get_preferred_mixer_attributes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_manager__get_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getProperty", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the value of the property with the specified key.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getProperty(java.lang.String)>
pub fn AudioManager::get_property(self : AudioManager, key : String) -> String? {
  let args = m_audio_manager__get_property.borrow_args(1)
  args.set_string(0, key)
  let value = m_audio_manager__get_property.invoke_string(self.0, args)
  args.drop_locals()
  m_audio_manager__get_property.release_args()
  value
}

///|
let m_audio_manager__get_routing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getRouting", b"(I)I", false,
)

///|
/// Returns the current audio routing bit vector for a specified mode.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getRouting(int)>
pub fn AudioManager::get_routing(self : AudioManager, mode : Int32) -> Int32 {
  let value = m_audio_manager__get_routing.invoke_i32_i32(self.0, mode)
  value
}

///|
let m_audio_manager__get_stream_max_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getStreamMaxVolume", b"(I)I", false,
)

///|
/// Returns the maximum volume index for a particular stream.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getStreamMaxVolume(int)>
pub fn AudioManager::get_stream_max_volume(
  self : AudioManager,
  stream_type : Int32,
) -> Int32 {
  let value = m_audio_manager__get_stream_max_volume.invoke_i32_i32(
    self.0,
    stream_type,
  )
  value
}

///|
let m_audio_manager__get_stream_min_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getStreamMinVolume", b"(I)I", false,
)

///|
/// Returns the minimum volume index for a particular stream.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getStreamMinVolume(int)>
pub fn AudioManager::get_stream_min_volume(
  self : AudioManager,
  stream_type : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_manager__get_stream_min_volume.invoke_i32_i32(
    self.0,
    stream_type,
  )
  value
}

///|
pub fn AudioManager::get_stream_min_volume_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_manager__get_stream_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getStreamVolume", b"(I)I", false,
)

///|
/// Returns the current volume index for a particular stream.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getStreamVolume(int)>
pub fn AudioManager::get_stream_volume(
  self : AudioManager,
  stream_type : Int32,
) -> Int32 {
  let value = m_audio_manager__get_stream_volume.invoke_i32_i32(
    self.0,
    stream_type,
  )
  value
}

///|
let m_audio_manager__get_stream_volume_db : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getStreamVolumeDb", b"(III)F", false,
)

///|
/// Returns the volume in dB (decibel) for the given stream type at the given volume index, on the given type of audio output device.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getStreamVolumeDb(int,%20int,%20int)>
pub fn AudioManager::get_stream_volume_db(
  self : AudioManager,
  stream_type : Int32,
  index : Int32,
  device_type : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_audio_manager__get_stream_volume_db.borrow_args(3)
  args.set_i32(0, stream_type)
  args.set_i32(1, index)
  args.set_i32(2, device_type)
  let value = m_audio_manager__get_stream_volume_db.invoke_f32(self.0, args)
  m_audio_manager__get_stream_volume_db.release_args()
  value
}

///|
pub fn AudioManager::get_stream_volume_db_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_manager__get_supported_device_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getSupportedDeviceTypes", b"(I)Ljava/util/Set;",
  false,
)

///|
/// Returns a Set of unique Integers corresponding to audio device type identifiers that can potentially be connected to the system and meeting the criteria specified in the direction parameter.
/// signature: (I)Ljava/util/Set<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getSupportedDeviceTypes(int)>
pub fn AudioManager::get_supported_device_types(
  self : AudioManager,
  direction : Int32,
) -> @JavaUtil.Set[@JavaLang.Integer] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_audio_manager__get_supported_device_types.invoke_obj_i32(
    self.0,
    direction,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn AudioManager::get_supported_device_types_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_audio_manager__get_supported_mixer_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getSupportedMixerAttributes", b"(Landroid/media/AudioDeviceInfo;)Ljava/util/List;",
  false,
)

///|
/// Returns the `AudioMixerAttributes` that can be used to set as preferred mixer attributes via `#setPreferredMixerAttributes(` AudioAttributes, AudioDeviceInfo, AudioMixerAttributes)}.
/// signature: (Landroid/media/AudioDeviceInfo;)Ljava/util/List<Landroid/media/AudioMixerAttributes;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getSupportedMixerAttributes(android.media.AudioDeviceInfo)>
pub fn[T : IsAudioDeviceInfo] AudioManager::get_supported_mixer_attributes(
  self : AudioManager,
  device : T,
) -> @JavaUtil.List[AudioMixerAttributes] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_manager__get_supported_mixer_attributes.invoke_obj_obj(
    self.0,
    device.as_audio_device_info().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AudioManager::get_supported_mixer_attributes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_manager__get_vibrate_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getVibrateSetting", b"(I)I", false,
)

///|
/// Returns whether the user's vibrate setting for a vibrate type.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getVibrateSetting(int)>
pub fn AudioManager::get_vibrate_setting(
  self : AudioManager,
  vibrate_type : Int32,
) -> Int32 {
  let value = m_audio_manager__get_vibrate_setting.invoke_i32_i32(
    self.0,
    vibrate_type,
  )
  value
}

///|
let m_audio_manager__get_volume_group_id_for_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getVolumeGroupIdForAttributes", b"(Landroid/media/AudioAttributes;)I",
  false,
)

///|
/// Returns the volume group id associated to the given `AudioAttributes`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getVolumeGroupIdForAttributes(android.media.AudioAttributes)>
pub fn[T : IsAudioAttributes] AudioManager::get_volume_group_id_for_attributes(
  self : AudioManager,
  attributes : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_manager__get_volume_group_id_for_attributes.invoke_i32_obj(
    self.0,
    attributes.as_audio_attributes().as_jobject(),
  )
  value
}

///|
pub fn AudioManager::get_volume_group_id_for_attributes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_manager__is_bluetooth_a2dp_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isBluetoothA2dpOn", b"()Z", false,
)

///|
/// Checks whether a Bluetooth A2DP audio peripheral is connected or not.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isBluetoothA2dpOn()>
pub fn AudioManager::is_bluetooth_a2dp_on(self : AudioManager) -> Bool {
  let value = m_audio_manager__is_bluetooth_a2dp_on.invoke_bool_0(self.0)
  value
}

///|
let m_audio_manager__is_bluetooth_sco_available_off_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isBluetoothScoAvailableOffCall", b"()Z", false,
)

///|
/// Indicates if current platform supports use of SCO for off call use cases.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isBluetoothScoAvailableOffCall()>
pub fn AudioManager::is_bluetooth_sco_available_off_call(
  self : AudioManager,
) -> Bool {
  let value = m_audio_manager__is_bluetooth_sco_available_off_call.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_audio_manager__is_bluetooth_sco_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isBluetoothScoOn", b"()Z", false,
)

///|
/// Checks whether communications use Bluetooth SCO.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isBluetoothScoOn()>
pub fn AudioManager::is_bluetooth_sco_on(self : AudioManager) -> Bool {
  let value = m_audio_manager__is_bluetooth_sco_on.invoke_bool_0(self.0)
  value
}

///|
let m_audio_manager__is_call_screening_mode_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isCallScreeningModeSupported", b"()Z", false,
)

///|
/// Indicates if the platform supports a special call screening and call monitoring mode.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isCallScreeningModeSupported()>
pub fn AudioManager::is_call_screening_mode_supported(
  self : AudioManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_audio_manager__is_call_screening_mode_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AudioManager::is_call_screening_mode_supported_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_audio_manager__is_haptic_playback_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isHapticPlaybackSupported", b"()Z", true,
)

///|
/// Return if audio haptic coupled playback is supported or not.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isHapticPlaybackSupported()>
pub fn AudioManager::is_haptic_playback_supported() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_manager__is_haptic_playback_supported.invoke_static_bool_0()
  value
}

///|
pub fn AudioManager::is_haptic_playback_supported_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_manager__is_microphone_mute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isMicrophoneMute", b"()Z", false,
)

///|
/// Checks whether the microphone mute is on or off.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isMicrophoneMute()>
pub fn AudioManager::is_microphone_mute(self : AudioManager) -> Bool {
  let value = m_audio_manager__is_microphone_mute.invoke_bool_0(self.0)
  value
}

///|
let m_audio_manager__is_music_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isMusicActive", b"()Z", false,
)

///|
/// Checks whether any music is active.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isMusicActive()>
pub fn AudioManager::is_music_active(self : AudioManager) -> Bool {
  let value = m_audio_manager__is_music_active.invoke_bool_0(self.0)
  value
}

///|
let m_audio_manager__is_offloaded_playback_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isOffloadedPlaybackSupported", b"(Landroid/media/AudioFormat;Landroid/media/AudioAttributes;)Z",
  true,
)

///|
/// Returns whether offloaded playback of an audio format is supported on the device.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isOffloadedPlaybackSupported(android.media.AudioFormat,%20android.media.AudioAttributes)>
pub fn[T0 : IsAudioFormat, T1 : IsAudioAttributes] AudioManager::is_offloaded_playback_supported(
  format : T0,
  attributes : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_audio_manager__is_offloaded_playback_supported.borrow_args(2)
  let held0 = format.as_audio_format().as_jobject()
  args.set_obj(0, held0)
  let held1 = attributes.as_audio_attributes().as_jobject()
  args.set_obj(1, held1)
  let value = m_audio_manager__is_offloaded_playback_supported.invoke_static_bool(
    args,
  )
  m_audio_manager__is_offloaded_playback_supported.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn AudioManager::is_offloaded_playback_supported_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_manager__is_ramping_ringer_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isRampingRingerEnabled", b"()Z", false,
)

///|
/// Returns the current user setting for ramping ringer on incoming phone call ringtone.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isRampingRingerEnabled()>
pub fn AudioManager::is_ramping_ringer_enabled(
  self : AudioManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_audio_manager__is_ramping_ringer_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn AudioManager::is_ramping_ringer_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_audio_manager__is_speakerphone_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isSpeakerphoneOn", b"()Z", false,
)

///|
/// Checks whether the speakerphone is on or off.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isSpeakerphoneOn()>
pub fn AudioManager::is_speakerphone_on(self : AudioManager) -> Bool {
  let value = m_audio_manager__is_speakerphone_on.invoke_bool_0(self.0)
  value
}

///|
let m_audio_manager__is_stream_mute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isStreamMute", b"(I)Z", false,
)

///|
/// Returns the current mute state for a particular stream.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isStreamMute(int)>
pub fn AudioManager::is_stream_mute(
  self : AudioManager,
  stream_type : Int32,
) -> Bool {
  let value = m_audio_manager__is_stream_mute.invoke_bool_i32(
    self.0,
    stream_type,
  )
  value
}

///|
let m_audio_manager__is_surround_format_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isSurroundFormatEnabled", b"(I)Z", false,
)

///|
/// Gets whether a certain surround format is enabled or not.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isSurroundFormatEnabled(int)>
pub fn AudioManager::is_surround_format_enabled(
  self : AudioManager,
  audio_format : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_manager__is_surround_format_enabled.invoke_bool_i32(
    self.0,
    audio_format,
  )
  value
}

///|
pub fn AudioManager::is_surround_format_enabled_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__is_volume_fixed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isVolumeFixed", b"()Z", false,
)

///|
/// Indicates if the device implements a fixed volume policy.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isVolumeFixed()>
pub fn AudioManager::is_volume_fixed(self : AudioManager) -> Bool {
  let value = m_audio_manager__is_volume_fixed.invoke_bool_0(self.0)
  value
}

///|
let m_audio_manager__is_volume_group_muted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isVolumeGroupMuted", b"(I)Z", false,
)

///|
/// Returns the current mute state for a particular volume group associated to the given id.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isVolumeGroupMuted(int)>
pub fn AudioManager::is_volume_group_muted(
  self : AudioManager,
  group_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_audio_manager__is_volume_group_muted.invoke_bool_i32(
    self.0,
    group_id,
  )
  value
}

///|
pub fn AudioManager::is_volume_group_muted_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_manager__is_wired_headset_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"isWiredHeadsetOn", b"()Z", false,
)

///|
/// Checks whether a wired headset is connected or not.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#isWiredHeadsetOn()>
pub fn AudioManager::is_wired_headset_on(self : AudioManager) -> Bool {
  let value = m_audio_manager__is_wired_headset_on.invoke_bool_0(self.0)
  value
}

///|
let m_audio_manager__load_sound_effects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"loadSoundEffects", b"()V", false,
)

///|
/// Load Sound effects. This method must be called when sound effects are enabled.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#loadSoundEffects()>
pub fn AudioManager::load_sound_effects(self : AudioManager) -> Unit {
  m_audio_manager__load_sound_effects.invoke_void_0(self.0)
}

///|
let m_audio_manager__microphones : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getMicrophones", b"()Ljava/util/List;", false,
)

///|
/// Returns a list of `MicrophoneInfo` that corresponds to the characteristics of all available microphones.
/// signature: ()Ljava/util/List<Landroid/media/MicrophoneInfo;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getMicrophones()>
pub fn AudioManager::microphones(
  self : AudioManager,
) -> @JavaUtil.List[MicrophoneInfo]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_audio_manager__microphones.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn AudioManager::microphones_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_audio_manager__mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getMode", b"()I", false,
)

///|
/// Returns the current audio mode.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getMode()>
pub fn AudioManager::mode(self : AudioManager) -> Int32 {
  let value = m_audio_manager__mode.invoke_i32_0(self.0)
  value
}

///|
let m_audio_manager__play_sound_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"playSoundEffect", b"(I)V", false,
)

///|
/// Plays a sound effect (Key clicks, lid open/close...)
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#playSoundEffect(int)>
pub fn AudioManager::play_sound_effect(
  self : AudioManager,
  effect_type : Int32,
) -> Unit {
  m_audio_manager__play_sound_effect.invoke_void_i32(self.0, effect_type)
}

///|
let m_audio_manager__play_sound_effect_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"playSoundEffect", b"(IF)V", false,
)

///|
/// Plays a sound effect (Key clicks, lid open/close...)
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#playSoundEffect(int,%20float)>
pub fn AudioManager::play_sound_effect_float(
  self : AudioManager,
  effect_type : Int32,
  volume : Float,
) -> Unit {
  m_audio_manager__play_sound_effect_float.invoke_void_i32_f32(
    self.0,
    effect_type,
    volume,
  )
}

///|
let m_audio_manager__register_audio_device_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"registerAudioDeviceCallback", b"(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Registers an `AudioDeviceCallback` object to receive notifications of changes to the set of connected audio devices.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#registerAudioDeviceCallback(android.media.AudioDeviceCallback,%20android.os.Handler)>
pub fn[T0 : IsAudioDeviceCallback, T1 : @AndroidOs.IsHandler] AudioManager::register_audio_device_callback(
  self : AudioManager,
  callback : T0,
  handler : T1?,
) -> Unit {
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_audio_manager__register_audio_device_callback.invoke_void_obj_obj(
    self.0,
    callback.as_audio_device_callback().as_jobject(),
    held1,
  )
}

///|
let m_audio_manager__register_audio_playback_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"registerAudioPlaybackCallback", b"(Landroid/media/AudioManager$AudioPlaybackCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Register a callback to be notified of audio playback changes through `AudioPlaybackCallback`
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#registerAudioPlaybackCallback(android.media.AudioManager.AudioPlaybackCallback,%20android.os.Handler)>
pub fn[T0 : IsAudioManager_AudioPlaybackCallback, T1 : @AndroidOs.IsHandler] AudioManager::register_audio_playback_callback(
  self : AudioManager,
  cb : T0,
  handler : T1?,
) -> Unit {
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_audio_manager__register_audio_playback_callback.invoke_void_obj_obj(
    self.0,
    cb.as_audio_manager_audio_playback_callback().as_jobject(),
    held1,
  )
}

///|
let m_audio_manager__register_audio_recording_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"registerAudioRecordingCallback", b"(Landroid/media/AudioManager$AudioRecordingCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Register a callback to be notified of audio recording changes through `AudioRecordingCallback`
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#registerAudioRecordingCallback(android.media.AudioManager.AudioRecordingCallback,%20android.os.Handler)>
pub fn[T0 : IsAudioManager_AudioRecordingCallback, T1 : @AndroidOs.IsHandler] AudioManager::register_audio_recording_callback(
  self : AudioManager,
  cb : T0,
  handler : T1?,
) -> Unit {
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_audio_manager__register_audio_recording_callback.invoke_void_obj_obj(
    self.0,
    cb.as_audio_manager_audio_recording_callback().as_jobject(),
    held1,
  )
}

///|
let m_audio_manager__register_media_button_event_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"registerMediaButtonEventReceiver", b"(Landroid/content/ComponentName;)V",
  false,
)

///|
/// Register a component to be the sole receiver of MEDIA_BUTTON intents.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#registerMediaButtonEventReceiver(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] AudioManager::register_media_button_event_receiver(
  self : AudioManager,
  event_receiver : T,
) -> Unit {
  m_audio_manager__register_media_button_event_receiver.invoke_void_obj(
    self.0,
    event_receiver.as_component_name().as_jobject(),
  )
}

///|
let m_audio_manager__register_media_button_event_receiver_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"registerMediaButtonEventReceiver", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Register a component to be the sole receiver of MEDIA_BUTTON intents.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#registerMediaButtonEventReceiver(android.app.PendingIntent)>
pub fn AudioManager::register_media_button_event_receiver_pending_intent(
  self : AudioManager,
  event_receiver : @JniRuntime.JObject,
) -> Unit {
  m_audio_manager__register_media_button_event_receiver_pending_intent.invoke_void_obj(
    self.0,
    event_receiver.as_jobject(),
  )
}

///|
let m_audio_manager__register_remote_control_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"registerRemoteControlClient", b"(Landroid/media/RemoteControlClient;)V",
  false,
)

///|
/// Registers the remote control client for providing information to display on the remote controls.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#registerRemoteControlClient(android.media.RemoteControlClient)>
pub fn[T : IsRemoteControlClient] AudioManager::register_remote_control_client(
  self : AudioManager,
  rc_client : T,
) -> Unit {
  m_audio_manager__register_remote_control_client.invoke_void_obj(
    self.0,
    rc_client.as_remote_control_client().as_jobject(),
  )
}

///|
let m_audio_manager__register_remote_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"registerRemoteController", b"(Landroid/media/RemoteController;)Z",
  false,
)

///|
/// Registers a `RemoteController` instance for it to receive media metadata updates and playback state information from applications using `RemoteControlClient`, and control their playback.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#registerRemoteController(android.media.RemoteController)>
pub fn[T : IsRemoteController] AudioManager::register_remote_controller(
  self : AudioManager,
  rctlr : T,
) -> Bool {
  let value = m_audio_manager__register_remote_controller.invoke_bool_obj(
    self.0,
    rctlr.as_remote_controller().as_jobject(),
  )
  value
}

///|
let m_audio_manager__remove_on_communication_device_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"removeOnCommunicationDeviceChangedListener", b"(Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;)V",
  false,
)

///|
/// Removes a previously added listener of changes to the communication audio device.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#removeOnCommunicationDeviceChangedListener(android.media.AudioManager.OnCommunicationDeviceChangedListener)>
pub fn[T : IsAudioManager_OnCommunicationDeviceChangedListener] AudioManager::remove_on_communication_device_changed_listener(
  self : AudioManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_audio_manager__remove_on_communication_device_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_audio_manager_on_communication_device_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn AudioManager::remove_on_communication_device_changed_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__remove_on_mode_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"removeOnModeChangedListener", b"(Landroid/media/AudioManager$OnModeChangedListener;)V",
  false,
)

///|
/// Removes a previously added listener for changes to audio mode.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#removeOnModeChangedListener(android.media.AudioManager.OnModeChangedListener)>
pub fn[T : IsAudioManager_OnModeChangedListener] AudioManager::remove_on_mode_changed_listener(
  self : AudioManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_audio_manager__remove_on_mode_changed_listener.invoke_void_obj(
    self.0,
    listener.as_audio_manager_on_mode_changed_listener().as_jobject(),
  )
}

///|
pub fn AudioManager::remove_on_mode_changed_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__remove_on_preferred_mixer_attributes_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"removeOnPreferredMixerAttributesChangedListener",
  b"(Landroid/media/AudioManager$OnPreferredMixerAttributesChangedListener;)V", false,
)

///|
/// Removes a previously added listener of changes to the preferred mixer attributes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#removeOnPreferredMixerAttributesChangedListener(android.media.AudioManager.OnPreferredMixerAttributesChangedListener)>
pub fn[T : IsAudioManager_OnPreferredMixerAttributesChangedListener] AudioManager::remove_on_preferred_mixer_attributes_changed_listener(
  self : AudioManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_audio_manager__remove_on_preferred_mixer_attributes_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_audio_manager_on_preferred_mixer_attributes_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn AudioManager::remove_on_preferred_mixer_attributes_changed_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_manager__request_audio_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"requestAudioFocus", b"(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I",
  false,
)

///|
/// Request audio focus.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#requestAudioFocus(android.media.AudioManager.OnAudioFocusChangeListener,%20int,%20int)>
pub fn[T : IsAudioManager_OnAudioFocusChangeListener] AudioManager::request_audio_focus(
  self : AudioManager,
  l : T,
  stream_type : Int32,
  duration_hint : Int32,
) -> Int32 {
  let args = m_audio_manager__request_audio_focus.borrow_args(3)
  let held0 = l.as_audio_manager_on_audio_focus_change_listener().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, stream_type)
  args.set_i32(2, duration_hint)
  let value = m_audio_manager__request_audio_focus.invoke_i32(self.0, args)
  m_audio_manager__request_audio_focus.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_audio_manager__request_audio_focus_audio_focus_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"requestAudioFocus", b"(Landroid/media/AudioFocusRequest;)I",
  false,
)

///|
/// Request audio focus.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#requestAudioFocus(android.media.AudioFocusRequest)>
pub fn[T : IsAudioFocusRequest] AudioManager::request_audio_focus_audio_focus_request(
  self : AudioManager,
  focus_request : T,
) -> Int32 {
  let value = m_audio_manager__request_audio_focus_audio_focus_request.invoke_i32_obj(
    self.0,
    focus_request.as_audio_focus_request().as_jobject(),
  )
  value
}

///|
let m_audio_manager__ringer_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getRingerMode", b"()I", false,
)

///|
/// Returns the current ringtone mode.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getRingerMode()>
pub fn AudioManager::ringer_mode(self : AudioManager) -> Int32 {
  let value = m_audio_manager__ringer_mode.invoke_i32_0(self.0)
  value
}

///|
let m_audio_manager__set_allowed_capture_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setAllowedCapturePolicy", b"(I)V", false,
)

///|
/// Specifies whether the audio played by this app may or may not be captured by other apps or the system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setAllowedCapturePolicy(int)>
pub fn AudioManager::set_allowed_capture_policy(
  self : AudioManager,
  capture_policy : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_manager__set_allowed_capture_policy.invoke_void_i32(
    self.0,
    capture_policy,
  )
}

///|
pub fn AudioManager::set_allowed_capture_policy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_manager__set_bluetooth_a2dp_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setBluetoothA2dpOn", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setBluetoothA2dpOn(boolean)>
pub fn AudioManager::set_bluetooth_a2dp_on(
  self : AudioManager,
  on : Bool,
) -> Unit {
  m_audio_manager__set_bluetooth_a2dp_on.invoke_void_bool(self.0, on)
}

///|
let m_audio_manager__set_bluetooth_sco_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setBluetoothScoOn", b"(Z)V", false,
)

///|
/// Request use of Bluetooth SCO headset for communications.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setBluetoothScoOn(boolean)>
pub fn AudioManager::set_bluetooth_sco_on(
  self : AudioManager,
  on : Bool,
) -> Unit {
  m_audio_manager__set_bluetooth_sco_on.invoke_void_bool(self.0, on)
}

///|
let m_audio_manager__set_communication_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setCommunicationDevice", b"(Landroid/media/AudioDeviceInfo;)Z",
  false,
)

///|
/// Selects the audio device that should be used for communication use cases, for instance voice or video calls.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setCommunicationDevice(android.media.AudioDeviceInfo)>
pub fn[T : IsAudioDeviceInfo] AudioManager::set_communication_device(
  self : AudioManager,
  device : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_manager__set_communication_device.invoke_bool_obj(
    self.0,
    device.as_audio_device_info().as_jobject(),
  )
  value
}

///|
pub fn AudioManager::set_communication_device_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__set_encoded_surround_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setEncodedSurroundMode", b"(I)Z", false,
)

///|
/// Sets the surround sound mode.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setEncodedSurroundMode(int)>
pub fn AudioManager::set_encoded_surround_mode(
  self : AudioManager,
  mode : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_manager__set_encoded_surround_mode.invoke_bool_i32(
    self.0,
    mode,
  )
  value
}

///|
pub fn AudioManager::set_encoded_surround_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__set_microphone_mute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setMicrophoneMute", b"(Z)V", false,
)

///|
/// Sets the microphone mute on or off.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setMicrophoneMute(boolean)>
pub fn AudioManager::set_microphone_mute(
  self : AudioManager,
  on : Bool,
) -> Unit {
  m_audio_manager__set_microphone_mute.invoke_void_bool(self.0, on)
}

///|
let m_audio_manager__set_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setMode", b"(I)V", false,
)

///|
/// Sets the audio mode.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setMode(int)>
pub fn AudioManager::set_mode(self : AudioManager, mode : Int32) -> Unit {
  m_audio_manager__set_mode.invoke_void_i32(self.0, mode)
}

///|
let m_audio_manager__set_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setParameters", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets a variable number of parameter values to audio hardware.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setParameters(java.lang.String)>
pub fn AudioManager::set_parameters(
  self : AudioManager,
  key_value_pairs : String,
) -> Unit {
  let args = m_audio_manager__set_parameters.borrow_args(1)
  args.set_string(0, key_value_pairs)
  m_audio_manager__set_parameters.invoke_void(self.0, args)
  args.drop_locals()
  m_audio_manager__set_parameters.release_args()
}

///|
let m_audio_manager__set_preferred_mixer_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setPreferredMixerAttributes", b"(Landroid/media/AudioAttributes;Landroid/media/AudioDeviceInfo;Landroid/media/AudioMixerAttributes;)Z",
  false,
)

///|
/// Configures the mixer attributes for a particular `AudioAttributes` over a given `AudioDeviceInfo`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setPreferredMixerAttributes(android.media.AudioAttributes,%20android.media.AudioDeviceInfo,%20android.media.AudioMixerAttributes)>
pub fn[
  T0 : IsAudioAttributes,
  T1 : IsAudioDeviceInfo,
  T2 : IsAudioMixerAttributes,
] AudioManager::set_preferred_mixer_attributes(
  self : AudioManager,
  attributes : T0,
  device : T1,
  mixer_attributes : T2,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_audio_manager__set_preferred_mixer_attributes.borrow_args(3)
  let held0 = attributes.as_audio_attributes().as_jobject()
  args.set_obj(0, held0)
  let held1 = device.as_audio_device_info().as_jobject()
  args.set_obj(1, held1)
  let held2 = mixer_attributes.as_audio_mixer_attributes().as_jobject()
  args.set_obj(2, held2)
  let value = m_audio_manager__set_preferred_mixer_attributes.invoke_bool(
    self.0,
    args,
  )
  m_audio_manager__set_preferred_mixer_attributes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn AudioManager::set_preferred_mixer_attributes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_audio_manager__set_ringer_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setRingerMode", b"(I)V", false,
)

///|
/// Sets the ringer mode.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setRingerMode(int)>
pub fn AudioManager::set_ringer_mode(
  self : AudioManager,
  ringer_mode : Int32,
) -> Unit {
  m_audio_manager__set_ringer_mode.invoke_void_i32(self.0, ringer_mode)
}

///|
let m_audio_manager__set_routing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setRouting", b"(III)V", false,
)

///|
/// Sets the audio routing for a specified mode
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setRouting(int,%20int,%20int)>
pub fn AudioManager::set_routing(
  self : AudioManager,
  mode : Int32,
  routes : Int32,
  mask : Int32,
) -> Unit {
  let args = m_audio_manager__set_routing.borrow_args(3)
  args.set_i32(0, mode)
  args.set_i32(1, routes)
  args.set_i32(2, mask)
  m_audio_manager__set_routing.invoke_void(self.0, args)
  m_audio_manager__set_routing.release_args()
}

///|
let m_audio_manager__set_speakerphone_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setSpeakerphoneOn", b"(Z)V", false,
)

///|
/// Sets the speakerphone on or off.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setSpeakerphoneOn(boolean)>
pub fn AudioManager::set_speakerphone_on(
  self : AudioManager,
  on : Bool,
) -> Unit {
  m_audio_manager__set_speakerphone_on.invoke_void_bool(self.0, on)
}

///|
let m_audio_manager__set_stream_mute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setStreamMute", b"(IZ)V", false,
)

///|
/// Mute or unmute an audio stream.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setStreamMute(int,%20boolean)>
pub fn AudioManager::set_stream_mute(
  self : AudioManager,
  stream_type : Int32,
  state : Bool,
) -> Unit {
  let args = m_audio_manager__set_stream_mute.borrow_args(2)
  args.set_i32(0, stream_type)
  args.set_bool(1, state)
  m_audio_manager__set_stream_mute.invoke_void(self.0, args)
  m_audio_manager__set_stream_mute.release_args()
}

///|
let m_audio_manager__set_stream_solo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setStreamSolo", b"(IZ)V", false,
)

///|
/// Solo or unsolo a particular stream.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setStreamSolo(int,%20boolean)>
pub fn AudioManager::set_stream_solo(
  self : AudioManager,
  stream_type : Int32,
  state : Bool,
) -> Unit {
  let args = m_audio_manager__set_stream_solo.borrow_args(2)
  args.set_i32(0, stream_type)
  args.set_bool(1, state)
  m_audio_manager__set_stream_solo.invoke_void(self.0, args)
  m_audio_manager__set_stream_solo.release_args()
}

///|
let m_audio_manager__set_stream_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setStreamVolume", b"(III)V", false,
)

///|
/// Sets the volume index for a particular stream.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setStreamVolume(int,%20int,%20int)>
pub fn AudioManager::set_stream_volume(
  self : AudioManager,
  stream_type : Int32,
  index : Int32,
  flags : Int32,
) -> Unit {
  let args = m_audio_manager__set_stream_volume.borrow_args(3)
  args.set_i32(0, stream_type)
  args.set_i32(1, index)
  args.set_i32(2, flags)
  m_audio_manager__set_stream_volume.invoke_void(self.0, args)
  m_audio_manager__set_stream_volume.release_args()
}

///|
let m_audio_manager__set_surround_format_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setSurroundFormatEnabled", b"(IZ)Z", false,
)

///|
/// Sets and persists a certain surround format as enabled or not.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setSurroundFormatEnabled(int,%20boolean)>
pub fn AudioManager::set_surround_format_enabled(
  self : AudioManager,
  audio_format : Int32,
  enabled : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_audio_manager__set_surround_format_enabled.borrow_args(2)
  args.set_i32(0, audio_format)
  args.set_bool(1, enabled)
  let value = m_audio_manager__set_surround_format_enabled.invoke_bool(
    self.0,
    args,
  )
  m_audio_manager__set_surround_format_enabled.release_args()
  value
}

///|
pub fn AudioManager::set_surround_format_enabled_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_manager__set_vibrate_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setVibrateSetting", b"(II)V", false,
)

///|
/// Sets the setting for when the vibrate type should vibrate.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setVibrateSetting(int,%20int)>
pub fn AudioManager::set_vibrate_setting(
  self : AudioManager,
  vibrate_type : Int32,
  vibrate_setting : Int32,
) -> Unit {
  m_audio_manager__set_vibrate_setting.invoke_void_i32_i32(
    self.0,
    vibrate_type,
    vibrate_setting,
  )
}

///|
let m_audio_manager__set_wired_headset_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"setWiredHeadsetOn", b"(Z)V", false,
)

///|
/// Sets audio routing to the wired headset on or off.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#setWiredHeadsetOn(boolean)>
pub fn AudioManager::set_wired_headset_on(
  self : AudioManager,
  on : Bool,
) -> Unit {
  m_audio_manager__set_wired_headset_on.invoke_void_bool(self.0, on)
}

///|
let m_audio_manager__should_vibrate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"shouldVibrate", b"(I)Z", false,
)

///|
/// Returns whether a particular type should vibrate according to user settings and the current ringer mode.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#shouldVibrate(int)>
pub fn AudioManager::should_vibrate(
  self : AudioManager,
  vibrate_type : Int32,
) -> Bool {
  let value = m_audio_manager__should_vibrate.invoke_bool_i32(
    self.0,
    vibrate_type,
  )
  value
}

///|
let m_audio_manager__spatializer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"getSpatializer", b"()Landroid/media/Spatializer;",
  false,
)

///|
/// Return a handle to the optional platform's `Spatializer`
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#getSpatializer()>
pub fn AudioManager::spatializer(
  self : AudioManager,
) -> Spatializer raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_audio_manager__spatializer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Spatializer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Spatializer::from_jobject(obj)
  }
}

///|
pub fn AudioManager::spatializer_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_audio_manager__start_bluetooth_sco : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"startBluetoothSco", b"()V", false,
)

///|
/// Start bluetooth SCO audio connection.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#startBluetoothSco()>
pub fn AudioManager::start_bluetooth_sco(self : AudioManager) -> Unit {
  m_audio_manager__start_bluetooth_sco.invoke_void_0(self.0)
}

///|
let m_audio_manager__stop_bluetooth_sco : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"stopBluetoothSco", b"()V", false,
)

///|
/// Stop bluetooth SCO audio connection.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#stopBluetoothSco()>
pub fn AudioManager::stop_bluetooth_sco(self : AudioManager) -> Unit {
  m_audio_manager__stop_bluetooth_sco.invoke_void_0(self.0)
}

///|
let m_audio_manager__unload_sound_effects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"unloadSoundEffects", b"()V", false,
)

///|
/// Unload Sound effects.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#unloadSoundEffects()>
pub fn AudioManager::unload_sound_effects(self : AudioManager) -> Unit {
  m_audio_manager__unload_sound_effects.invoke_void_0(self.0)
}

///|
let m_audio_manager__unregister_audio_device_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"unregisterAudioDeviceCallback", b"(Landroid/media/AudioDeviceCallback;)V",
  false,
)

///|
/// Unregisters an `AudioDeviceCallback` object which has been previously registered to receive notifications of changes to the set of connected audio devices.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#unregisterAudioDeviceCallback(android.media.AudioDeviceCallback)>
pub fn[T : IsAudioDeviceCallback] AudioManager::unregister_audio_device_callback(
  self : AudioManager,
  callback : T,
) -> Unit {
  m_audio_manager__unregister_audio_device_callback.invoke_void_obj(
    self.0,
    callback.as_audio_device_callback().as_jobject(),
  )
}

///|
let m_audio_manager__unregister_audio_playback_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"unregisterAudioPlaybackCallback", b"(Landroid/media/AudioManager$AudioPlaybackCallback;)V",
  false,
)

///|
/// Unregister an audio playback callback previously registered with `#registerAudioPlaybackCallback(AudioPlaybackCallback, Handler)`.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#unregisterAudioPlaybackCallback(android.media.AudioManager.AudioPlaybackCallback)>
pub fn[T : IsAudioManager_AudioPlaybackCallback] AudioManager::unregister_audio_playback_callback(
  self : AudioManager,
  cb : T,
) -> Unit {
  m_audio_manager__unregister_audio_playback_callback.invoke_void_obj(
    self.0,
    cb.as_audio_manager_audio_playback_callback().as_jobject(),
  )
}

///|
let m_audio_manager__unregister_audio_recording_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"unregisterAudioRecordingCallback", b"(Landroid/media/AudioManager$AudioRecordingCallback;)V",
  false,
)

///|
/// Unregister an audio recording callback previously registered with `#registerAudioRecordingCallback(AudioRecordingCallback, Handler)`.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#unregisterAudioRecordingCallback(android.media.AudioManager.AudioRecordingCallback)>
pub fn[T : IsAudioManager_AudioRecordingCallback] AudioManager::unregister_audio_recording_callback(
  self : AudioManager,
  cb : T,
) -> Unit {
  m_audio_manager__unregister_audio_recording_callback.invoke_void_obj(
    self.0,
    cb.as_audio_manager_audio_recording_callback().as_jobject(),
  )
}

///|
let m_audio_manager__unregister_media_button_event_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"unregisterMediaButtonEventReceiver", b"(Landroid/content/ComponentName;)V",
  false,
)

///|
/// Unregister the receiver of MEDIA_BUTTON intents.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#unregisterMediaButtonEventReceiver(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] AudioManager::unregister_media_button_event_receiver(
  self : AudioManager,
  event_receiver : T,
) -> Unit {
  m_audio_manager__unregister_media_button_event_receiver.invoke_void_obj(
    self.0,
    event_receiver.as_component_name().as_jobject(),
  )
}

///|
let m_audio_manager__unregister_media_button_event_receiver_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"unregisterMediaButtonEventReceiver", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Unregister the receiver of MEDIA_BUTTON intents.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#unregisterMediaButtonEventReceiver(android.app.PendingIntent)>
pub fn AudioManager::unregister_media_button_event_receiver_pending_intent(
  self : AudioManager,
  event_receiver : @JniRuntime.JObject,
) -> Unit {
  m_audio_manager__unregister_media_button_event_receiver_pending_intent.invoke_void_obj(
    self.0,
    event_receiver.as_jobject(),
  )
}

///|
let m_audio_manager__unregister_remote_control_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"unregisterRemoteControlClient", b"(Landroid/media/RemoteControlClient;)V",
  false,
)

///|
/// Unregisters the remote control client that was providing information to display on the remote controls.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#unregisterRemoteControlClient(android.media.RemoteControlClient)>
pub fn[T : IsRemoteControlClient] AudioManager::unregister_remote_control_client(
  self : AudioManager,
  rc_client : T,
) -> Unit {
  m_audio_manager__unregister_remote_control_client.invoke_void_obj(
    self.0,
    rc_client.as_remote_control_client().as_jobject(),
  )
}

///|
let m_audio_manager__unregister_remote_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager", b"unregisterRemoteController", b"(Landroid/media/RemoteController;)V",
  false,
)

///|
/// Unregisters a `RemoteController`, causing it to no longer receive media metadata and playback state information, and no longer be capable of controlling playback.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager#unregisterRemoteController(android.media.RemoteController)>
pub fn[T : IsRemoteController] AudioManager::unregister_remote_controller(
  self : AudioManager,
  rctlr : T,
) -> Unit {
  m_audio_manager__unregister_remote_controller.invoke_void_obj(
    self.0,
    rctlr.as_remote_controller().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioManager::cast(obj : T) -> AudioManager? {
  @JniRuntime.cast(obj.as_jobject())
}

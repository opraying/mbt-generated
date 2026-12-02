/// This class provides methods to play DTMF tones (ITU-T Recommendation Q.23), call supervisory tones (3GPP TS 22.001, CEPT) and proprietary tones (3GPP TS 31.111).
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator>
/// java: android.media.ToneGenerator
pub struct ToneGenerator(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ToneGenerator with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ToneGenerator with from_jobject(obj) {
  ToneGenerator(obj)
}

pub impl @JniRuntime.JavaObject for ToneGenerator with static_class_name() {
  Some(b"android/media/ToneGenerator")
}

pub impl Eq for ToneGenerator with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ToneGenerator with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ToneGenerator with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ToneGenerator with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ToneGenerator with Eq::{equal, not_equal}

pub extend ToneGenerator with Hash::{hash_combine, hash}

pub extend ToneGenerator with Show::{output, to_string}

pub impl @debug.Debug for ToneGenerator with to_repr(self) {
  @debug.Repr::opaque_("ToneGenerator", @debug.Repr::literal(self.0.to_string()))
}

pub extend ToneGenerator with @debug.Debug::{to_repr}

pub(open) trait IsToneGenerator {
  as_tone_generator(Self) -> ToneGenerator
}

pub impl IsToneGenerator for ToneGenerator with as_tone_generator(self) {
  self
}

pub extend ToneGenerator with IsToneGenerator::{as_tone_generator}

pub impl @JavaLang.IsObject for ToneGenerator with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ToneGenerator with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#MAX_VOLUME>
pub const ToneGenerator_MAX_VOLUME : Int = 100

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#MIN_VOLUME>
pub const ToneGenerator_MIN_VOLUME : Int = 0

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ABBR_ALERT>
pub const ToneGenerator_TONE_CDMA_ABBR_ALERT : Int = 97

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ABBR_INTERCEPT>
pub const ToneGenerator_TONE_CDMA_ABBR_INTERCEPT : Int = 37

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ABBR_REORDER>
pub const ToneGenerator_TONE_CDMA_ABBR_REORDER : Int = 39

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ALERT_AUTOREDIAL_LITE>
pub const ToneGenerator_TONE_CDMA_ALERT_AUTOREDIAL_LITE : Int = 87

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ALERT_CALL_GUARD>
pub const ToneGenerator_TONE_CDMA_ALERT_CALL_GUARD : Int = 93

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ALERT_INCALL_LITE>
pub const ToneGenerator_TONE_CDMA_ALERT_INCALL_LITE : Int = 91

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ALERT_NETWORK_LITE>
pub const ToneGenerator_TONE_CDMA_ALERT_NETWORK_LITE : Int = 86

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ANSWER>
pub const ToneGenerator_TONE_CDMA_ANSWER : Int = 42

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALLDROP_LITE>
pub const ToneGenerator_TONE_CDMA_CALLDROP_LITE : Int = 95

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_INTERGROUP>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_INTERGROUP : Int = 46

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_NORMAL>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_NORMAL : Int = 45

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_PAT3>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_PAT3 : Int = 48

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_PAT5>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_PAT5 : Int = 50

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_PAT6>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_PAT6 : Int = 51

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_PAT7>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_PAT7 : Int = 52

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_PING_RING>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_PING_RING : Int = 49

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_SP_PRI>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_SP_PRI : Int = 47

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CONFIRM>
pub const ToneGenerator_TONE_CDMA_CONFIRM : Int = 41

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_DIAL_TONE_LITE>
pub const ToneGenerator_TONE_CDMA_DIAL_TONE_LITE : Int = 34

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_EMERGENCY_RINGBACK>
pub const ToneGenerator_TONE_CDMA_EMERGENCY_RINGBACK : Int = 92

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_L>
pub const ToneGenerator_TONE_CDMA_HIGH_L : Int = 53

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_PBX_L>
pub const ToneGenerator_TONE_CDMA_HIGH_PBX_L : Int = 71

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_PBX_SLS>
pub const ToneGenerator_TONE_CDMA_HIGH_PBX_SLS : Int = 80

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_PBX_SS>
pub const ToneGenerator_TONE_CDMA_HIGH_PBX_SS : Int = 74

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_PBX_SSL>
pub const ToneGenerator_TONE_CDMA_HIGH_PBX_SSL : Int = 77

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_PBX_S_X4>
pub const ToneGenerator_TONE_CDMA_HIGH_PBX_S_X4 : Int = 83

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_SLS>
pub const ToneGenerator_TONE_CDMA_HIGH_SLS : Int = 65

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_SS>
pub const ToneGenerator_TONE_CDMA_HIGH_SS : Int = 56

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_SSL>
pub const ToneGenerator_TONE_CDMA_HIGH_SSL : Int = 59

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_SS_2>
pub const ToneGenerator_TONE_CDMA_HIGH_SS_2 : Int = 62

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_S_X4>
pub const ToneGenerator_TONE_CDMA_HIGH_S_X4 : Int = 68

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_INTERCEPT>
pub const ToneGenerator_TONE_CDMA_INTERCEPT : Int = 36

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_KEYPAD_VOLUME_KEY_LITE>
pub const ToneGenerator_TONE_CDMA_KEYPAD_VOLUME_KEY_LITE : Int = 89

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_L>
pub const ToneGenerator_TONE_CDMA_LOW_L : Int = 55

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_PBX_L>
pub const ToneGenerator_TONE_CDMA_LOW_PBX_L : Int = 73

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_PBX_SLS>
pub const ToneGenerator_TONE_CDMA_LOW_PBX_SLS : Int = 82

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_PBX_SS>
pub const ToneGenerator_TONE_CDMA_LOW_PBX_SS : Int = 76

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_PBX_SSL>
pub const ToneGenerator_TONE_CDMA_LOW_PBX_SSL : Int = 79

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_PBX_S_X4>
pub const ToneGenerator_TONE_CDMA_LOW_PBX_S_X4 : Int = 85

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_SLS>
pub const ToneGenerator_TONE_CDMA_LOW_SLS : Int = 67

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_SS>
pub const ToneGenerator_TONE_CDMA_LOW_SS : Int = 58

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_SSL>
pub const ToneGenerator_TONE_CDMA_LOW_SSL : Int = 61

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_SS_2>
pub const ToneGenerator_TONE_CDMA_LOW_SS_2 : Int = 64

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_S_X4>
pub const ToneGenerator_TONE_CDMA_LOW_S_X4 : Int = 70

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_L>
pub const ToneGenerator_TONE_CDMA_MED_L : Int = 54

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_PBX_L>
pub const ToneGenerator_TONE_CDMA_MED_PBX_L : Int = 72

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_PBX_SLS>
pub const ToneGenerator_TONE_CDMA_MED_PBX_SLS : Int = 81

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_PBX_SS>
pub const ToneGenerator_TONE_CDMA_MED_PBX_SS : Int = 75

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_PBX_SSL>
pub const ToneGenerator_TONE_CDMA_MED_PBX_SSL : Int = 78

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_PBX_S_X4>
pub const ToneGenerator_TONE_CDMA_MED_PBX_S_X4 : Int = 84

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_SLS>
pub const ToneGenerator_TONE_CDMA_MED_SLS : Int = 66

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_SS>
pub const ToneGenerator_TONE_CDMA_MED_SS : Int = 57

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_SSL>
pub const ToneGenerator_TONE_CDMA_MED_SSL : Int = 60

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_SS_2>
pub const ToneGenerator_TONE_CDMA_MED_SS_2 : Int = 63

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_S_X4>
pub const ToneGenerator_TONE_CDMA_MED_S_X4 : Int = 69

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_NETWORK_BUSY>
pub const ToneGenerator_TONE_CDMA_NETWORK_BUSY : Int = 40

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_NETWORK_BUSY_ONE_SHOT>
pub const ToneGenerator_TONE_CDMA_NETWORK_BUSY_ONE_SHOT : Int = 96

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_NETWORK_CALLWAITING>
pub const ToneGenerator_TONE_CDMA_NETWORK_CALLWAITING : Int = 43

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_NETWORK_USA_RINGBACK>
pub const ToneGenerator_TONE_CDMA_NETWORK_USA_RINGBACK : Int = 35

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ONE_MIN_BEEP>
pub const ToneGenerator_TONE_CDMA_ONE_MIN_BEEP : Int = 88

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_PIP>
pub const ToneGenerator_TONE_CDMA_PIP : Int = 44

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_PRESSHOLDKEY_LITE>
pub const ToneGenerator_TONE_CDMA_PRESSHOLDKEY_LITE : Int = 90

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_REORDER>
pub const ToneGenerator_TONE_CDMA_REORDER : Int = 38

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_SIGNAL_OFF>
pub const ToneGenerator_TONE_CDMA_SIGNAL_OFF : Int = 98

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_SOFT_ERROR_LITE>
pub const ToneGenerator_TONE_CDMA_SOFT_ERROR_LITE : Int = 94

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_0>
pub const ToneGenerator_TONE_DTMF_0 : Int = 0

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_1>
pub const ToneGenerator_TONE_DTMF_1 : Int = 1

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_2>
pub const ToneGenerator_TONE_DTMF_2 : Int = 2

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_3>
pub const ToneGenerator_TONE_DTMF_3 : Int = 3

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_4>
pub const ToneGenerator_TONE_DTMF_4 : Int = 4

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_5>
pub const ToneGenerator_TONE_DTMF_5 : Int = 5

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_6>
pub const ToneGenerator_TONE_DTMF_6 : Int = 6

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_7>
pub const ToneGenerator_TONE_DTMF_7 : Int = 7

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_8>
pub const ToneGenerator_TONE_DTMF_8 : Int = 8

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_9>
pub const ToneGenerator_TONE_DTMF_9 : Int = 9

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_A>
pub const ToneGenerator_TONE_DTMF_A : Int = 12

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_B>
pub const ToneGenerator_TONE_DTMF_B : Int = 13

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_C>
pub const ToneGenerator_TONE_DTMF_C : Int = 14

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_D>
pub const ToneGenerator_TONE_DTMF_D : Int = 15

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_P>
pub const ToneGenerator_TONE_DTMF_P : Int = 11

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_S>
pub const ToneGenerator_TONE_DTMF_S : Int = 10

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_PROP_ACK>
pub const ToneGenerator_TONE_PROP_ACK : Int = 25

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_PROP_BEEP>
pub const ToneGenerator_TONE_PROP_BEEP : Int = 24

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_PROP_BEEP2>
pub const ToneGenerator_TONE_PROP_BEEP2 : Int = 28

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_PROP_NACK>
pub const ToneGenerator_TONE_PROP_NACK : Int = 26

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_PROP_PROMPT>
pub const ToneGenerator_TONE_PROP_PROMPT : Int = 27

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_BUSY>
pub const ToneGenerator_TONE_SUP_BUSY : Int = 17

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_CALL_WAITING>
pub const ToneGenerator_TONE_SUP_CALL_WAITING : Int = 22

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_CONFIRM>
pub const ToneGenerator_TONE_SUP_CONFIRM : Int = 32

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_CONGESTION>
pub const ToneGenerator_TONE_SUP_CONGESTION : Int = 18

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_CONGESTION_ABBREV>
pub const ToneGenerator_TONE_SUP_CONGESTION_ABBREV : Int = 31

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_DIAL>
pub const ToneGenerator_TONE_SUP_DIAL : Int = 16

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_ERROR>
pub const ToneGenerator_TONE_SUP_ERROR : Int = 21

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_INTERCEPT>
pub const ToneGenerator_TONE_SUP_INTERCEPT : Int = 29

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_INTERCEPT_ABBREV>
pub const ToneGenerator_TONE_SUP_INTERCEPT_ABBREV : Int = 30

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_PIP>
pub const ToneGenerator_TONE_SUP_PIP : Int = 33

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_RADIO_ACK>
pub const ToneGenerator_TONE_SUP_RADIO_ACK : Int = 19

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_RADIO_NOTAVAIL>
pub const ToneGenerator_TONE_SUP_RADIO_NOTAVAIL : Int = 20

/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_RINGTONE>
pub const ToneGenerator_TONE_SUP_RINGTONE : Int = 23

let m_tone_generator__audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/ToneGenerator", b"getAudioSessionId", b"()I", false)
/// Returns the audio session ID.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#getAudioSessionId()>
pub fn ToneGenerator::audio_session_id(self : ToneGenerator) -> Int {
  let value = m_tone_generator__audio_session_id.invoke_i32_0(self.0)
  value
}

let m_tone_generator__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/ToneGenerator", b"finalize", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#finalize()>
pub fn ToneGenerator::finalize(self : ToneGenerator) -> Unit {
  m_tone_generator__finalize.invoke_void_0(self.0)
}

let m_tone_generator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/ToneGenerator", b"<init>", b"(II)V", false)
/// ToneGenerator class contructor specifying output stream type and volume.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#ToneGenerator(int,%20int)>
pub fn ToneGenerator::new(stream_type : Int, volume : Int) -> ToneGenerator {
  let args = m_tone_generator__new.borrow_args(2)
  args.set_i32(0, stream_type)
  args.set_i32(1, volume)
  let made = m_tone_generator__new.invoke_new(args)
  m_tone_generator__new.release_args()
  match made {
    Some(obj) => ToneGenerator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ToneGenerator::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_tone_generator__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/ToneGenerator", b"release", b"()V", false)
/// Releases resources associated with this ToneGenerator object.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#release()>
pub fn ToneGenerator::release(self : ToneGenerator) -> Unit {
  m_tone_generator__release.invoke_void_0(self.0)
}

let m_tone_generator__start_tone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/ToneGenerator", b"startTone", b"(I)Z", false)
/// This method starts the playback of a tone of the specified type.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#startTone(int)>
pub fn ToneGenerator::start_tone(self : ToneGenerator, tone_type : Int) -> Bool {
  let value = m_tone_generator__start_tone.invoke_bool_i32(self.0, tone_type)
  value
}

let m_tone_generator__start_tone_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/ToneGenerator", b"startTone", b"(II)Z", false)
/// This method starts the playback of a tone of the specified type for the specified duration.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#startTone(int,%20int)>
pub fn ToneGenerator::start_tone_int(self : ToneGenerator, tone_type : Int, duration_ms : Int) -> Bool {
  let args = m_tone_generator__start_tone_int.borrow_args(2)
  args.set_i32(0, tone_type)
  args.set_i32(1, duration_ms)
  let value = m_tone_generator__start_tone_int.invoke_bool(self.0, args)
  m_tone_generator__start_tone_int.release_args()
  value
}

let m_tone_generator__stop_tone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/ToneGenerator", b"stopTone", b"()V", false)
/// This method stops the tone currently playing playback.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#stopTone()>
pub fn ToneGenerator::stop_tone(self : ToneGenerator) -> Unit {
  m_tone_generator__stop_tone.invoke_void_0(self.0)
}

pub fn[T : @JniRuntime.JavaObject] ToneGenerator::cast(obj : T) -> ToneGenerator? {
  @JniRuntime.cast(obj.as_jobject())
}


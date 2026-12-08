///|
/// This class provides methods to play DTMF tones (ITU-T Recommendation Q.23), call supervisory tones (3GPP TS 22.001, CEPT) and proprietary tones (3GPP TS 31.111).
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator>
/// java: android.media.ToneGenerator
pub struct ToneGenerator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ToneGenerator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ToneGenerator with fn from_jobject(obj) {
  ToneGenerator(obj)
}

///|
pub impl @JniRuntime.JavaObject for ToneGenerator with fn static_class_name() {
  Some(b"android/media/ToneGenerator")
}

///|
pub impl Eq for ToneGenerator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ToneGenerator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ToneGenerator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ToneGenerator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ToneGenerator with Eq::{equal, not_equal}

///|
pub extend ToneGenerator with Hash::{hash_combine, hash}

///|
pub extend ToneGenerator with Show::{output, to_string}

///|
pub impl @debug.Debug for ToneGenerator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ToneGenerator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ToneGenerator with @debug.Debug::{to_repr}

///|
pub(open) trait IsToneGenerator {
  fn as_tone_generator(Self) -> ToneGenerator
}

///|
pub impl IsToneGenerator for ToneGenerator with fn as_tone_generator(self) {
  self
}

///|
pub extend ToneGenerator with IsToneGenerator::{as_tone_generator}

///|
pub impl @JavaLang.IsObject for ToneGenerator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ToneGenerator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#MAX_VOLUME>
pub const ToneGenerator_MAX_VOLUME : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#MIN_VOLUME>
pub const ToneGenerator_MIN_VOLUME : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ABBR_ALERT>
pub const ToneGenerator_TONE_CDMA_ABBR_ALERT : Int32 = 97

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ABBR_INTERCEPT>
pub const ToneGenerator_TONE_CDMA_ABBR_INTERCEPT : Int32 = 37

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ABBR_REORDER>
pub const ToneGenerator_TONE_CDMA_ABBR_REORDER : Int32 = 39

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ALERT_AUTOREDIAL_LITE>
pub const ToneGenerator_TONE_CDMA_ALERT_AUTOREDIAL_LITE : Int32 = 87

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ALERT_CALL_GUARD>
pub const ToneGenerator_TONE_CDMA_ALERT_CALL_GUARD : Int32 = 93

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ALERT_INCALL_LITE>
pub const ToneGenerator_TONE_CDMA_ALERT_INCALL_LITE : Int32 = 91

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ALERT_NETWORK_LITE>
pub const ToneGenerator_TONE_CDMA_ALERT_NETWORK_LITE : Int32 = 86

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ANSWER>
pub const ToneGenerator_TONE_CDMA_ANSWER : Int32 = 42

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALLDROP_LITE>
pub const ToneGenerator_TONE_CDMA_CALLDROP_LITE : Int32 = 95

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_INTERGROUP>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_INTERGROUP : Int32 = 46

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_NORMAL>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_NORMAL : Int32 = 45

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_PAT3>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_PAT3 : Int32 = 48

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_PAT5>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_PAT5 : Int32 = 50

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_PAT6>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_PAT6 : Int32 = 51

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_PAT7>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_PAT7 : Int32 = 52

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_PING_RING>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_PING_RING : Int32 = 49

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CALL_SIGNAL_ISDN_SP_PRI>
pub const ToneGenerator_TONE_CDMA_CALL_SIGNAL_ISDN_SP_PRI : Int32 = 47

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_CONFIRM>
pub const ToneGenerator_TONE_CDMA_CONFIRM : Int32 = 41

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_DIAL_TONE_LITE>
pub const ToneGenerator_TONE_CDMA_DIAL_TONE_LITE : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_EMERGENCY_RINGBACK>
pub const ToneGenerator_TONE_CDMA_EMERGENCY_RINGBACK : Int32 = 92

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_L>
pub const ToneGenerator_TONE_CDMA_HIGH_L : Int32 = 53

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_PBX_L>
pub const ToneGenerator_TONE_CDMA_HIGH_PBX_L : Int32 = 71

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_PBX_SLS>
pub const ToneGenerator_TONE_CDMA_HIGH_PBX_SLS : Int32 = 80

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_PBX_SS>
pub const ToneGenerator_TONE_CDMA_HIGH_PBX_SS : Int32 = 74

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_PBX_SSL>
pub const ToneGenerator_TONE_CDMA_HIGH_PBX_SSL : Int32 = 77

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_PBX_S_X4>
pub const ToneGenerator_TONE_CDMA_HIGH_PBX_S_X4 : Int32 = 83

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_SLS>
pub const ToneGenerator_TONE_CDMA_HIGH_SLS : Int32 = 65

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_SS>
pub const ToneGenerator_TONE_CDMA_HIGH_SS : Int32 = 56

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_SSL>
pub const ToneGenerator_TONE_CDMA_HIGH_SSL : Int32 = 59

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_SS_2>
pub const ToneGenerator_TONE_CDMA_HIGH_SS_2 : Int32 = 62

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_HIGH_S_X4>
pub const ToneGenerator_TONE_CDMA_HIGH_S_X4 : Int32 = 68

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_INTERCEPT>
pub const ToneGenerator_TONE_CDMA_INTERCEPT : Int32 = 36

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_KEYPAD_VOLUME_KEY_LITE>
pub const ToneGenerator_TONE_CDMA_KEYPAD_VOLUME_KEY_LITE : Int32 = 89

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_L>
pub const ToneGenerator_TONE_CDMA_LOW_L : Int32 = 55

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_PBX_L>
pub const ToneGenerator_TONE_CDMA_LOW_PBX_L : Int32 = 73

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_PBX_SLS>
pub const ToneGenerator_TONE_CDMA_LOW_PBX_SLS : Int32 = 82

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_PBX_SS>
pub const ToneGenerator_TONE_CDMA_LOW_PBX_SS : Int32 = 76

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_PBX_SSL>
pub const ToneGenerator_TONE_CDMA_LOW_PBX_SSL : Int32 = 79

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_PBX_S_X4>
pub const ToneGenerator_TONE_CDMA_LOW_PBX_S_X4 : Int32 = 85

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_SLS>
pub const ToneGenerator_TONE_CDMA_LOW_SLS : Int32 = 67

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_SS>
pub const ToneGenerator_TONE_CDMA_LOW_SS : Int32 = 58

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_SSL>
pub const ToneGenerator_TONE_CDMA_LOW_SSL : Int32 = 61

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_SS_2>
pub const ToneGenerator_TONE_CDMA_LOW_SS_2 : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_LOW_S_X4>
pub const ToneGenerator_TONE_CDMA_LOW_S_X4 : Int32 = 70

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_L>
pub const ToneGenerator_TONE_CDMA_MED_L : Int32 = 54

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_PBX_L>
pub const ToneGenerator_TONE_CDMA_MED_PBX_L : Int32 = 72

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_PBX_SLS>
pub const ToneGenerator_TONE_CDMA_MED_PBX_SLS : Int32 = 81

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_PBX_SS>
pub const ToneGenerator_TONE_CDMA_MED_PBX_SS : Int32 = 75

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_PBX_SSL>
pub const ToneGenerator_TONE_CDMA_MED_PBX_SSL : Int32 = 78

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_PBX_S_X4>
pub const ToneGenerator_TONE_CDMA_MED_PBX_S_X4 : Int32 = 84

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_SLS>
pub const ToneGenerator_TONE_CDMA_MED_SLS : Int32 = 66

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_SS>
pub const ToneGenerator_TONE_CDMA_MED_SS : Int32 = 57

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_SSL>
pub const ToneGenerator_TONE_CDMA_MED_SSL : Int32 = 60

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_SS_2>
pub const ToneGenerator_TONE_CDMA_MED_SS_2 : Int32 = 63

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_MED_S_X4>
pub const ToneGenerator_TONE_CDMA_MED_S_X4 : Int32 = 69

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_NETWORK_BUSY>
pub const ToneGenerator_TONE_CDMA_NETWORK_BUSY : Int32 = 40

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_NETWORK_BUSY_ONE_SHOT>
pub const ToneGenerator_TONE_CDMA_NETWORK_BUSY_ONE_SHOT : Int32 = 96

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_NETWORK_CALLWAITING>
pub const ToneGenerator_TONE_CDMA_NETWORK_CALLWAITING : Int32 = 43

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_NETWORK_USA_RINGBACK>
pub const ToneGenerator_TONE_CDMA_NETWORK_USA_RINGBACK : Int32 = 35

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_ONE_MIN_BEEP>
pub const ToneGenerator_TONE_CDMA_ONE_MIN_BEEP : Int32 = 88

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_PIP>
pub const ToneGenerator_TONE_CDMA_PIP : Int32 = 44

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_PRESSHOLDKEY_LITE>
pub const ToneGenerator_TONE_CDMA_PRESSHOLDKEY_LITE : Int32 = 90

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_REORDER>
pub const ToneGenerator_TONE_CDMA_REORDER : Int32 = 38

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_SIGNAL_OFF>
pub const ToneGenerator_TONE_CDMA_SIGNAL_OFF : Int32 = 98

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_CDMA_SOFT_ERROR_LITE>
pub const ToneGenerator_TONE_CDMA_SOFT_ERROR_LITE : Int32 = 94

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_0>
pub const ToneGenerator_TONE_DTMF_0 : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_1>
pub const ToneGenerator_TONE_DTMF_1 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_2>
pub const ToneGenerator_TONE_DTMF_2 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_3>
pub const ToneGenerator_TONE_DTMF_3 : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_4>
pub const ToneGenerator_TONE_DTMF_4 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_5>
pub const ToneGenerator_TONE_DTMF_5 : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_6>
pub const ToneGenerator_TONE_DTMF_6 : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_7>
pub const ToneGenerator_TONE_DTMF_7 : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_8>
pub const ToneGenerator_TONE_DTMF_8 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_9>
pub const ToneGenerator_TONE_DTMF_9 : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_A>
pub const ToneGenerator_TONE_DTMF_A : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_B>
pub const ToneGenerator_TONE_DTMF_B : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_C>
pub const ToneGenerator_TONE_DTMF_C : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_D>
pub const ToneGenerator_TONE_DTMF_D : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_P>
pub const ToneGenerator_TONE_DTMF_P : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_DTMF_S>
pub const ToneGenerator_TONE_DTMF_S : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_PROP_ACK>
pub const ToneGenerator_TONE_PROP_ACK : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_PROP_BEEP>
pub const ToneGenerator_TONE_PROP_BEEP : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_PROP_BEEP2>
pub const ToneGenerator_TONE_PROP_BEEP2 : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_PROP_NACK>
pub const ToneGenerator_TONE_PROP_NACK : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_PROP_PROMPT>
pub const ToneGenerator_TONE_PROP_PROMPT : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_BUSY>
pub const ToneGenerator_TONE_SUP_BUSY : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_CALL_WAITING>
pub const ToneGenerator_TONE_SUP_CALL_WAITING : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_CONFIRM>
pub const ToneGenerator_TONE_SUP_CONFIRM : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_CONGESTION>
pub const ToneGenerator_TONE_SUP_CONGESTION : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_CONGESTION_ABBREV>
pub const ToneGenerator_TONE_SUP_CONGESTION_ABBREV : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_DIAL>
pub const ToneGenerator_TONE_SUP_DIAL : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_ERROR>
pub const ToneGenerator_TONE_SUP_ERROR : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_INTERCEPT>
pub const ToneGenerator_TONE_SUP_INTERCEPT : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_INTERCEPT_ABBREV>
pub const ToneGenerator_TONE_SUP_INTERCEPT_ABBREV : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_PIP>
pub const ToneGenerator_TONE_SUP_PIP : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_RADIO_ACK>
pub const ToneGenerator_TONE_SUP_RADIO_ACK : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_RADIO_NOTAVAIL>
pub const ToneGenerator_TONE_SUP_RADIO_NOTAVAIL : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#TONE_SUP_RINGTONE>
pub const ToneGenerator_TONE_SUP_RINGTONE : Int32 = 23

///|
let m_tone_generator__audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ToneGenerator", b"getAudioSessionId", b"()I", false,
)

///|
/// Returns the audio session ID.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#getAudioSessionId()>
pub fn ToneGenerator::audio_session_id(self : ToneGenerator) -> Int32 {
  let value = m_tone_generator__audio_session_id.invoke_i32_0(self.0)
  value
}

///|
let m_tone_generator__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ToneGenerator", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#finalize()>
pub fn ToneGenerator::finalize(self : ToneGenerator) -> Unit {
  m_tone_generator__finalize.invoke_void_0(self.0)
}

///|
let m_tone_generator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ToneGenerator", b"<init>", b"(II)V", false,
)

///|
/// ToneGenerator class contructor specifying output stream type and volume.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#ToneGenerator(int,%20int)>
pub fn ToneGenerator::new(stream_type : Int32, volume : Int32) -> ToneGenerator {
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

///|
let m_tone_generator__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ToneGenerator", b"release", b"()V", false,
)

///|
/// Releases resources associated with this ToneGenerator object.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#release()>
pub fn ToneGenerator::release(self : ToneGenerator) -> Unit {
  m_tone_generator__release.invoke_void_0(self.0)
}

///|
let m_tone_generator__start_tone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ToneGenerator", b"startTone", b"(I)Z", false,
)

///|
/// This method starts the playback of a tone of the specified type.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#startTone(int)>
pub fn ToneGenerator::start_tone(
  self : ToneGenerator,
  tone_type : Int32,
) -> Bool {
  let value = m_tone_generator__start_tone.invoke_bool_i32(self.0, tone_type)
  value
}

///|
let m_tone_generator__start_tone_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ToneGenerator", b"startTone", b"(II)Z", false,
)

///|
/// This method starts the playback of a tone of the specified type for the specified duration.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#startTone(int,%20int)>
pub fn ToneGenerator::start_tone_int(
  self : ToneGenerator,
  tone_type : Int32,
  duration_ms : Int32,
) -> Bool {
  let args = m_tone_generator__start_tone_int.borrow_args(2)
  args.set_i32(0, tone_type)
  args.set_i32(1, duration_ms)
  let value = m_tone_generator__start_tone_int.invoke_bool(self.0, args)
  m_tone_generator__start_tone_int.release_args()
  value
}

///|
let m_tone_generator__stop_tone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ToneGenerator", b"stopTone", b"()V", false,
)

///|
/// This method stops the tone currently playing playback.
/// Docs: <https://developer.android.com/reference/android/media/ToneGenerator#stopTone()>
pub fn ToneGenerator::stop_tone(self : ToneGenerator) -> Unit {
  m_tone_generator__stop_tone.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ToneGenerator::cast(
  obj : T,
) -> ToneGenerator? {
  @JniRuntime.cast(obj.as_jobject())
}

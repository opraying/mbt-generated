///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent>
/// java: android.speech.RecognizerIntent
pub struct RecognizerIntent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecognizerIntent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecognizerIntent with fn from_jobject(obj) {
  RecognizerIntent(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecognizerIntent with fn static_class_name() {
  Some(b"android/speech/RecognizerIntent")
}

///|
pub impl Eq for RecognizerIntent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecognizerIntent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecognizerIntent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecognizerIntent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecognizerIntent with Eq::{equal, not_equal}

///|
pub extend RecognizerIntent with Hash::{hash_combine, hash}

///|
pub extend RecognizerIntent with Show::{output, to_string}

///|
pub impl @debug.Debug for RecognizerIntent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecognizerIntent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecognizerIntent with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecognizerIntent {
  fn as_recognizer_intent(Self) -> RecognizerIntent
}

///|
pub impl IsRecognizerIntent for RecognizerIntent with fn as_recognizer_intent(
  self,
) {
  self
}

///|
pub extend RecognizerIntent with IsRecognizerIntent::{as_recognizer_intent}

///|
pub impl @JavaLang.IsObject for RecognizerIntent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecognizerIntent with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#ACTION_GET_LANGUAGE_DETAILS>
pub const RecognizerIntent_ACTION_GET_LANGUAGE_DETAILS : String = "android.speech.action.GET_LANGUAGE_DETAILS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#ACTION_RECOGNIZE_SPEECH>
pub const RecognizerIntent_ACTION_RECOGNIZE_SPEECH : String = "android.speech.action.RECOGNIZE_SPEECH"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#ACTION_VOICE_SEARCH_HANDS_FREE>
pub const RecognizerIntent_ACTION_VOICE_SEARCH_HANDS_FREE : String = "android.speech.action.VOICE_SEARCH_HANDS_FREE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#ACTION_WEB_SEARCH>
pub const RecognizerIntent_ACTION_WEB_SEARCH : String = "android.speech.action.WEB_SEARCH"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#DETAILS_META_DATA>
pub const RecognizerIntent_DETAILS_META_DATA : String = "android.speech.DETAILS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_AUDIO_INJECT_SOURCE>
pub const RecognizerIntent_EXTRA_AUDIO_INJECT_SOURCE : String = "android.speech.extra.AUDIO_INJECT_SOURCE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_AUDIO_SOURCE>
pub const RecognizerIntent_EXTRA_AUDIO_SOURCE : String = "android.speech.extra.AUDIO_SOURCE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_AUDIO_SOURCE_CHANNEL_COUNT>
pub const RecognizerIntent_EXTRA_AUDIO_SOURCE_CHANNEL_COUNT : String = "android.speech.extra.AUDIO_SOURCE_CHANNEL_COUNT"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_AUDIO_SOURCE_ENCODING>
pub const RecognizerIntent_EXTRA_AUDIO_SOURCE_ENCODING : String = "android.speech.extra.AUDIO_SOURCE_ENCODING"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_AUDIO_SOURCE_SAMPLING_RATE>
pub const RecognizerIntent_EXTRA_AUDIO_SOURCE_SAMPLING_RATE : String = "android.speech.extra.AUDIO_SOURCE_SAMPLING_RATE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_BIASING_STRINGS>
pub const RecognizerIntent_EXTRA_BIASING_STRINGS : String = "android.speech.extra.BIASING_STRINGS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_CALLING_PACKAGE>
pub const RecognizerIntent_EXTRA_CALLING_PACKAGE : String = "calling_package"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_CONFIDENCE_SCORES>
pub const RecognizerIntent_EXTRA_CONFIDENCE_SCORES : String = "android.speech.extra.CONFIDENCE_SCORES"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_ENABLE_BIASING_DEVICE_CONTEXT>
pub const RecognizerIntent_EXTRA_ENABLE_BIASING_DEVICE_CONTEXT : String = "android.speech.extra.ENABLE_BIASING_DEVICE_CONTEXT"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_ENABLE_FORMATTING>
pub const RecognizerIntent_EXTRA_ENABLE_FORMATTING : String = "android.speech.extra.ENABLE_FORMATTING"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_ENABLE_LANGUAGE_DETECTION>
pub const RecognizerIntent_EXTRA_ENABLE_LANGUAGE_DETECTION : String = "android.speech.extra.ENABLE_LANGUAGE_DETECTION"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_ENABLE_LANGUAGE_SWITCH>
pub const RecognizerIntent_EXTRA_ENABLE_LANGUAGE_SWITCH : String = "android.speech.extra.ENABLE_LANGUAGE_SWITCH"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_HIDE_PARTIAL_TRAILING_PUNCTUATION>
pub const RecognizerIntent_EXTRA_HIDE_PARTIAL_TRAILING_PUNCTUATION : String = "android.speech.extra.HIDE_PARTIAL_TRAILING_PUNCTUATION"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_LANGUAGE>
pub const RecognizerIntent_EXTRA_LANGUAGE : String = "android.speech.extra.LANGUAGE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_LANGUAGE_DETECTION_ALLOWED_LANGUAGES>
pub const RecognizerIntent_EXTRA_LANGUAGE_DETECTION_ALLOWED_LANGUAGES : String = "android.speech.extra.LANGUAGE_DETECTION_ALLOWED_LANGUAGES"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_LANGUAGE_MODEL>
pub const RecognizerIntent_EXTRA_LANGUAGE_MODEL : String = "android.speech.extra.LANGUAGE_MODEL"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_LANGUAGE_PREFERENCE>
pub const RecognizerIntent_EXTRA_LANGUAGE_PREFERENCE : String = "android.speech.extra.LANGUAGE_PREFERENCE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_LANGUAGE_SWITCH_ALLOWED_LANGUAGES>
pub const RecognizerIntent_EXTRA_LANGUAGE_SWITCH_ALLOWED_LANGUAGES : String = "android.speech.extra.LANGUAGE_SWITCH_ALLOWED_LANGUAGES"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_LANGUAGE_SWITCH_INITIAL_ACTIVE_DURATION_TIME_MILLIS>
pub const RecognizerIntent_EXTRA_LANGUAGE_SWITCH_INITIAL_ACTIVE_DURATION_TIME_MILLIS : String = "android.speech.extra.LANGUAGE_SWITCH_INITIAL_ACTIVE_DURATION_TIME_MILLIS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_LANGUAGE_SWITCH_MAX_SWITCHES>
pub const RecognizerIntent_EXTRA_LANGUAGE_SWITCH_MAX_SWITCHES : String = "android.speech.extra.LANGUAGE_SWITCH_MAX_SWITCHES"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_MASK_OFFENSIVE_WORDS>
pub const RecognizerIntent_EXTRA_MASK_OFFENSIVE_WORDS : String = "android.speech.extra.MASK_OFFENSIVE_WORDS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_MAX_RESULTS>
pub const RecognizerIntent_EXTRA_MAX_RESULTS : String = "android.speech.extra.MAX_RESULTS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_ONLY_RETURN_LANGUAGE_PREFERENCE>
pub const RecognizerIntent_EXTRA_ONLY_RETURN_LANGUAGE_PREFERENCE : String = "android.speech.extra.ONLY_RETURN_LANGUAGE_PREFERENCE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_ORIGIN>
pub const RecognizerIntent_EXTRA_ORIGIN : String = "android.speech.extra.ORIGIN"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_PARTIAL_RESULTS>
pub const RecognizerIntent_EXTRA_PARTIAL_RESULTS : String = "android.speech.extra.PARTIAL_RESULTS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_PREFER_OFFLINE>
pub const RecognizerIntent_EXTRA_PREFER_OFFLINE : String = "android.speech.extra.PREFER_OFFLINE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_PROMPT>
pub const RecognizerIntent_EXTRA_PROMPT : String = "android.speech.extra.PROMPT"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_REQUEST_WORD_CONFIDENCE>
pub const RecognizerIntent_EXTRA_REQUEST_WORD_CONFIDENCE : String = "android.speech.extra.REQUEST_WORD_CONFIDENCE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_REQUEST_WORD_TIMING>
pub const RecognizerIntent_EXTRA_REQUEST_WORD_TIMING : String = "android.speech.extra.REQUEST_WORD_TIMING"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_RESULTS>
pub const RecognizerIntent_EXTRA_RESULTS : String = "android.speech.extra.RESULTS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_RESULTS_PENDINGINTENT>
pub const RecognizerIntent_EXTRA_RESULTS_PENDINGINTENT : String = "android.speech.extra.RESULTS_PENDINGINTENT"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_RESULTS_PENDINGINTENT_BUNDLE>
pub const RecognizerIntent_EXTRA_RESULTS_PENDINGINTENT_BUNDLE : String = "android.speech.extra.RESULTS_PENDINGINTENT_BUNDLE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_SECURE>
pub const RecognizerIntent_EXTRA_SECURE : String = "android.speech.extras.EXTRA_SECURE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_SEGMENTED_SESSION>
pub const RecognizerIntent_EXTRA_SEGMENTED_SESSION : String = "android.speech.extra.SEGMENTED_SESSION"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_SPEECH_INPUT_COMPLETE_SILENCE_LENGTH_MILLIS>
pub const RecognizerIntent_EXTRA_SPEECH_INPUT_COMPLETE_SILENCE_LENGTH_MILLIS : String = "android.speech.extras.SPEECH_INPUT_COMPLETE_SILENCE_LENGTH_MILLIS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_SPEECH_INPUT_MINIMUM_LENGTH_MILLIS>
pub const RecognizerIntent_EXTRA_SPEECH_INPUT_MINIMUM_LENGTH_MILLIS : String = "android.speech.extras.SPEECH_INPUT_MINIMUM_LENGTH_MILLIS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_SPEECH_INPUT_POSSIBLY_COMPLETE_SILENCE_LENGTH_MILLIS>
pub const RecognizerIntent_EXTRA_SPEECH_INPUT_POSSIBLY_COMPLETE_SILENCE_LENGTH_MILLIS : String = "android.speech.extras.SPEECH_INPUT_POSSIBLY_COMPLETE_SILENCE_LENGTH_MILLIS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_SUPPORTED_LANGUAGES>
pub const RecognizerIntent_EXTRA_SUPPORTED_LANGUAGES : String = "android.speech.extra.SUPPORTED_LANGUAGES"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#EXTRA_WEB_SEARCH_ONLY>
pub const RecognizerIntent_EXTRA_WEB_SEARCH_ONLY : String = "android.speech.extra.WEB_SEARCH_ONLY"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#FORMATTING_OPTIMIZE_LATENCY>
pub const RecognizerIntent_FORMATTING_OPTIMIZE_LATENCY : String = "latency"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#FORMATTING_OPTIMIZE_QUALITY>
pub const RecognizerIntent_FORMATTING_OPTIMIZE_QUALITY : String = "quality"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#LANGUAGE_MODEL_FREE_FORM>
pub const RecognizerIntent_LANGUAGE_MODEL_FREE_FORM : String = "free_form"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#LANGUAGE_MODEL_WEB_SEARCH>
pub const RecognizerIntent_LANGUAGE_MODEL_WEB_SEARCH : String = "web_search"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#LANGUAGE_SWITCH_BALANCED>
pub const RecognizerIntent_LANGUAGE_SWITCH_BALANCED : String = "balanced"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#LANGUAGE_SWITCH_HIGH_PRECISION>
pub const RecognizerIntent_LANGUAGE_SWITCH_HIGH_PRECISION : String = "high_precision"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#LANGUAGE_SWITCH_QUICK_RESPONSE>
pub const RecognizerIntent_LANGUAGE_SWITCH_QUICK_RESPONSE : String = "quick_response"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#RESULT_AUDIO_ERROR>
pub const RecognizerIntent_RESULT_AUDIO_ERROR : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#RESULT_CLIENT_ERROR>
pub const RecognizerIntent_RESULT_CLIENT_ERROR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#RESULT_NETWORK_ERROR>
pub const RecognizerIntent_RESULT_NETWORK_ERROR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#RESULT_NO_MATCH>
pub const RecognizerIntent_RESULT_NO_MATCH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#RESULT_SERVER_ERROR>
pub const RecognizerIntent_RESULT_SERVER_ERROR : Int32 = 3

///|
let m_recognizer_intent__get_voice_details_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognizerIntent", b"getVoiceDetailsIntent", b"(Landroid/content/Context;)Landroid/content/Intent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerIntent#getVoiceDetailsIntent(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] RecognizerIntent::get_voice_details_intent(
  context : T,
) -> @AndroidContent.Intent? {
  let value = m_recognizer_intent__get_voice_details_intent.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RecognizerIntent::cast(
  obj : T,
) -> RecognizerIntent? {
  @JniRuntime.cast(obj.as_jobject())
}

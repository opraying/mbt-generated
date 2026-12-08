///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine>
/// java: android.speech.tts.TextToSpeech$Engine
pub struct TextToSpeech_Engine(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextToSpeech_Engine with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextToSpeech_Engine with fn from_jobject(
  obj,
) {
  TextToSpeech_Engine(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextToSpeech_Engine with fn static_class_name() {
  Some(b"android/speech/tts/TextToSpeech$Engine")
}

///|
pub impl Eq for TextToSpeech_Engine with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextToSpeech_Engine with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextToSpeech_Engine with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextToSpeech_Engine with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextToSpeech_Engine with Eq::{equal, not_equal}

///|
pub extend TextToSpeech_Engine with Hash::{hash_combine, hash}

///|
pub extend TextToSpeech_Engine with Show::{output, to_string}

///|
pub impl @debug.Debug for TextToSpeech_Engine with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextToSpeech_Engine",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextToSpeech_Engine with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextToSpeech_Engine {
  fn as_text_to_speech_engine(Self) -> TextToSpeech_Engine
}

///|
pub impl IsTextToSpeech_Engine for TextToSpeech_Engine with fn as_text_to_speech_engine(
  self,
) {
  self
}

///|
pub extend TextToSpeech_Engine with IsTextToSpeech_Engine::{
  as_text_to_speech_engine,
}

///|
pub impl @JavaLang.IsObject for TextToSpeech_Engine with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextToSpeech_Engine with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#ACTION_CHECK_TTS_DATA>
pub const TextToSpeech_Engine_ACTION_CHECK_TTS_DATA : String = "android.speech.tts.engine.CHECK_TTS_DATA"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#ACTION_GET_SAMPLE_TEXT>
pub const TextToSpeech_Engine_ACTION_GET_SAMPLE_TEXT : String = "android.speech.tts.engine.GET_SAMPLE_TEXT"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#ACTION_INSTALL_TTS_DATA>
pub const TextToSpeech_Engine_ACTION_INSTALL_TTS_DATA : String = "android.speech.tts.engine.INSTALL_TTS_DATA"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#ACTION_TTS_DATA_INSTALLED>
pub const TextToSpeech_Engine_ACTION_TTS_DATA_INSTALLED : String = "android.speech.tts.engine.TTS_DATA_INSTALLED"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#CHECK_VOICE_DATA_BAD_DATA>
pub const TextToSpeech_Engine_CHECK_VOICE_DATA_BAD_DATA : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#CHECK_VOICE_DATA_FAIL>
pub const TextToSpeech_Engine_CHECK_VOICE_DATA_FAIL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#CHECK_VOICE_DATA_MISSING_DATA>
pub const TextToSpeech_Engine_CHECK_VOICE_DATA_MISSING_DATA : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#CHECK_VOICE_DATA_MISSING_VOLUME>
pub const TextToSpeech_Engine_CHECK_VOICE_DATA_MISSING_VOLUME : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#CHECK_VOICE_DATA_PASS>
pub const TextToSpeech_Engine_CHECK_VOICE_DATA_PASS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#DEFAULT_STREAM>
pub const TextToSpeech_Engine_DEFAULT_STREAM : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#EXTRA_AVAILABLE_VOICES>
pub const TextToSpeech_Engine_EXTRA_AVAILABLE_VOICES : String = "availableVoices"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#EXTRA_CHECK_VOICE_DATA_FOR>
pub const TextToSpeech_Engine_EXTRA_CHECK_VOICE_DATA_FOR : String = "checkVoiceDataFor"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#EXTRA_SAMPLE_TEXT>
pub const TextToSpeech_Engine_EXTRA_SAMPLE_TEXT : String = "sampleText"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#EXTRA_TTS_DATA_INSTALLED>
pub const TextToSpeech_Engine_EXTRA_TTS_DATA_INSTALLED : String = "dataInstalled"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#EXTRA_UNAVAILABLE_VOICES>
pub const TextToSpeech_Engine_EXTRA_UNAVAILABLE_VOICES : String = "unavailableVoices"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#EXTRA_VOICE_DATA_FILES>
pub const TextToSpeech_Engine_EXTRA_VOICE_DATA_FILES : String = "dataFiles"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#EXTRA_VOICE_DATA_FILES_INFO>
pub const TextToSpeech_Engine_EXTRA_VOICE_DATA_FILES_INFO : String = "dataFilesInfo"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#EXTRA_VOICE_DATA_ROOT_DIRECTORY>
pub const TextToSpeech_Engine_EXTRA_VOICE_DATA_ROOT_DIRECTORY : String = "dataRoot"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#INTENT_ACTION_TTS_SERVICE>
pub const TextToSpeech_Engine_INTENT_ACTION_TTS_SERVICE : String = "android.intent.action.TTS_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#KEY_FEATURE_EMBEDDED_SYNTHESIS>
pub const TextToSpeech_Engine_KEY_FEATURE_EMBEDDED_SYNTHESIS : String = "embeddedTts"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#KEY_FEATURE_NETWORK_RETRIES_COUNT>
pub const TextToSpeech_Engine_KEY_FEATURE_NETWORK_RETRIES_COUNT : String = "networkRetriesCount"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#KEY_FEATURE_NETWORK_SYNTHESIS>
pub const TextToSpeech_Engine_KEY_FEATURE_NETWORK_SYNTHESIS : String = "networkTts"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#KEY_FEATURE_NETWORK_TIMEOUT_MS>
pub const TextToSpeech_Engine_KEY_FEATURE_NETWORK_TIMEOUT_MS : String = "networkTimeoutMs"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#KEY_FEATURE_NOT_INSTALLED>
pub const TextToSpeech_Engine_KEY_FEATURE_NOT_INSTALLED : String = "notInstalled"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#KEY_PARAM_PAN>
pub const TextToSpeech_Engine_KEY_PARAM_PAN : String = "pan"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#KEY_PARAM_SESSION_ID>
pub const TextToSpeech_Engine_KEY_PARAM_SESSION_ID : String = "sessionId"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#KEY_PARAM_STREAM>
pub const TextToSpeech_Engine_KEY_PARAM_STREAM : String = "streamType"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#KEY_PARAM_UTTERANCE_ID>
pub const TextToSpeech_Engine_KEY_PARAM_UTTERANCE_ID : String = "utteranceId"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#KEY_PARAM_VOLUME>
pub const TextToSpeech_Engine_KEY_PARAM_VOLUME : String = "volume"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#SERVICE_META_DATA>
pub const TextToSpeech_Engine_SERVICE_META_DATA : String = "android.speech.tts"

///|
let m_text_to_speech_engine__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech$Engine", b"<init>", b"(Landroid/speech/tts/TextToSpeech;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.Engine#Engine(android.speech.tts.TextToSpeech)>
pub fn[T : IsTextToSpeech] TextToSpeech_Engine::new(
  arg0 : T,
) -> TextToSpeech_Engine {
  let made = m_text_to_speech_engine__new.invoke_new_obj(
    arg0.as_text_to_speech().as_jobject(),
  )
  match made {
    Some(obj) => TextToSpeech_Engine::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextToSpeech_Engine::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TextToSpeech_Engine::cast(
  obj : T,
) -> TextToSpeech_Engine? {
  @JniRuntime.cast(obj.as_jobject())
}

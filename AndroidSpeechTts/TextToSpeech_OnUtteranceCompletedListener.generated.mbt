///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.OnUtteranceCompletedListener>
/// java: android.speech.tts.TextToSpeech$OnUtteranceCompletedListener
pub struct TextToSpeech_OnUtteranceCompletedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextToSpeech_OnUtteranceCompletedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextToSpeech_OnUtteranceCompletedListener with fn from_jobject(
  obj,
) {
  TextToSpeech_OnUtteranceCompletedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextToSpeech_OnUtteranceCompletedListener with fn static_class_name() {
  Some(b"android/speech/tts/TextToSpeech$OnUtteranceCompletedListener")
}

///|
pub impl Eq for TextToSpeech_OnUtteranceCompletedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TextToSpeech_OnUtteranceCompletedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextToSpeech_OnUtteranceCompletedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextToSpeech_OnUtteranceCompletedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextToSpeech_OnUtteranceCompletedListener with Eq::{equal, not_equal}

///|
pub extend TextToSpeech_OnUtteranceCompletedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TextToSpeech_OnUtteranceCompletedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TextToSpeech_OnUtteranceCompletedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TextToSpeech_OnUtteranceCompletedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextToSpeech_OnUtteranceCompletedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTextToSpeech_OnUtteranceCompletedListener {
  fn as_text_to_speech_on_utterance_completed_listener(Self) -> TextToSpeech_OnUtteranceCompletedListener
}

///|
pub impl IsTextToSpeech_OnUtteranceCompletedListener for TextToSpeech_OnUtteranceCompletedListener with fn as_text_to_speech_on_utterance_completed_listener(
  self,
) {
  self
}

///|
pub extend TextToSpeech_OnUtteranceCompletedListener with IsTextToSpeech_OnUtteranceCompletedListener::{
  as_text_to_speech_on_utterance_completed_listener,
}

///|
pub impl @JavaLang.IsObject for TextToSpeech_OnUtteranceCompletedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextToSpeech_OnUtteranceCompletedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_text_to_speech_on_utterance_completed_listener__on_utterance_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech$OnUtteranceCompletedListener", b"onUtteranceCompleted",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.OnUtteranceCompletedListener#onUtteranceCompleted(java.lang.String)>
pub fn TextToSpeech_OnUtteranceCompletedListener::on_utterance_completed(
  self : TextToSpeech_OnUtteranceCompletedListener,
  arg0 : String,
) -> Unit {
  let args = m_text_to_speech_on_utterance_completed_listener__on_utterance_completed.borrow_args(
    1,
  )
  args.set_string(0, arg0)
  m_text_to_speech_on_utterance_completed_listener__on_utterance_completed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech_on_utterance_completed_listener__on_utterance_completed.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] TextToSpeech_OnUtteranceCompletedListener::cast(
  obj : T,
) -> TextToSpeech_OnUtteranceCompletedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.speech.tts.TextToSpeech$OnUtteranceCompletedListener.onUtteranceCompleted`.
pub fn TextToSpeech_OnUtteranceCompletedListener::implement(
  on_utterance_completed : (String?) -> Unit raise?,
) -> TextToSpeech_OnUtteranceCompletedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/speech/tts/TextToSpeech$OnUtteranceCompletedListener"],
    (__sig, __args) => {
      if __sig == "onUtteranceCompleted(Ljava/lang/String;)V" &&
        __args.length() >= 1 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        on_utterance_completed(__a0)
        None
      } else {
        None
      }
    },
  )
  TextToSpeech_OnUtteranceCompletedListener::from_jobject(__proxy)
}

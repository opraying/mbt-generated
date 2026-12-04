/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.OnInitListener>
/// java: android.speech.tts.TextToSpeech$OnInitListener
pub struct TextToSpeech_OnInitListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TextToSpeech_OnInitListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TextToSpeech_OnInitListener with from_jobject(obj) {
  TextToSpeech_OnInitListener(obj)
}

pub impl @JniRuntime.JavaObject for TextToSpeech_OnInitListener with static_class_name() {
  Some(b"android/speech/tts/TextToSpeech$OnInitListener")
}

pub impl Eq for TextToSpeech_OnInitListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TextToSpeech_OnInitListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TextToSpeech_OnInitListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TextToSpeech_OnInitListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TextToSpeech_OnInitListener with Eq::{equal, not_equal}

pub extend TextToSpeech_OnInitListener with Hash::{hash_combine, hash}

pub extend TextToSpeech_OnInitListener with Show::{output, to_string}

pub impl @debug.Debug for TextToSpeech_OnInitListener with to_repr(self) {
  @debug.Repr::opaque_("TextToSpeech_OnInitListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend TextToSpeech_OnInitListener with @debug.Debug::{to_repr}

pub(open) trait IsTextToSpeech_OnInitListener {
  as_text_to_speech_on_init_listener(Self) -> TextToSpeech_OnInitListener
}

pub impl IsTextToSpeech_OnInitListener for TextToSpeech_OnInitListener with as_text_to_speech_on_init_listener(self) {
  self
}

pub extend TextToSpeech_OnInitListener with IsTextToSpeech_OnInitListener::{as_text_to_speech_on_init_listener}

pub impl @JavaLang.IsObject for TextToSpeech_OnInitListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend TextToSpeech_OnInitListener with @JavaLang.IsObject::{as_object}

let m_text_to_speech_on_init_listener__on_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/speech/tts/TextToSpeech$OnInitListener", b"onInit", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.OnInitListener#onInit(int)>
pub fn TextToSpeech_OnInitListener::on_init(self : TextToSpeech_OnInitListener, arg0 : Int) -> Unit {
  m_text_to_speech_on_init_listener__on_init.invoke_void_i32(self.0, arg0)
}

pub fn[T : @JniRuntime.JavaObject] TextToSpeech_OnInitListener::cast(obj : T) -> TextToSpeech_OnInitListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.speech.tts.TextToSpeech$OnInitListener.onInit`.
pub fn TextToSpeech_OnInitListener::implement(on_init : (Int) -> Unit raise?) -> TextToSpeech_OnInitListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/speech/tts/TextToSpeech$OnInitListener"], (__sig, __args) => {
    if __sig == "onInit(I)V" && __args.length() >= 1 {
      let __a0 = @JniRuntime.unbox_int(__args[0])
      on_init(__a0)
      None
    } else {
      None
    }
  })
  TextToSpeech_OnInitListener::from_jobject(__proxy)
}


///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech>
/// java: android.speech.tts.TextToSpeech
pub struct TextToSpeech(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextToSpeech with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextToSpeech with fn from_jobject(obj) {
  TextToSpeech(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextToSpeech with fn static_class_name() {
  Some(b"android/speech/tts/TextToSpeech")
}

///|
pub impl Eq for TextToSpeech with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextToSpeech with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextToSpeech with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextToSpeech with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextToSpeech with Eq::{equal, not_equal}

///|
pub extend TextToSpeech with Hash::{hash_combine, hash}

///|
pub extend TextToSpeech with Show::{output, to_string}

///|
pub impl @debug.Debug for TextToSpeech with fn to_repr(self) {
  @debug.Repr::opaque_("TextToSpeech", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TextToSpeech with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextToSpeech {
  fn as_text_to_speech(Self) -> TextToSpeech
}

///|
pub impl IsTextToSpeech for TextToSpeech with fn as_text_to_speech(self) {
  self
}

///|
pub extend TextToSpeech with IsTextToSpeech::{as_text_to_speech}

///|
pub impl @JavaLang.IsObject for TextToSpeech with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextToSpeech with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#ACTION_TTS_QUEUE_PROCESSING_COMPLETED>
pub const TextToSpeech_ACTION_TTS_QUEUE_PROCESSING_COMPLETED : String = "android.speech.tts.TTS_QUEUE_PROCESSING_COMPLETED"

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#ERROR>
pub const TextToSpeech_ERROR : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#ERROR_INVALID_REQUEST>
pub const TextToSpeech_ERROR_INVALID_REQUEST : Int32 = -8

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#ERROR_NETWORK>
pub const TextToSpeech_ERROR_NETWORK : Int32 = -6

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#ERROR_NETWORK_TIMEOUT>
pub const TextToSpeech_ERROR_NETWORK_TIMEOUT : Int32 = -7

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#ERROR_NOT_INSTALLED_YET>
pub const TextToSpeech_ERROR_NOT_INSTALLED_YET : Int32 = -9

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#ERROR_OUTPUT>
pub const TextToSpeech_ERROR_OUTPUT : Int32 = -5

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#ERROR_SERVICE>
pub const TextToSpeech_ERROR_SERVICE : Int32 = -4

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#ERROR_SYNTHESIS>
pub const TextToSpeech_ERROR_SYNTHESIS : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#LANG_AVAILABLE>
pub const TextToSpeech_LANG_AVAILABLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#LANG_COUNTRY_AVAILABLE>
pub const TextToSpeech_LANG_COUNTRY_AVAILABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#LANG_COUNTRY_VAR_AVAILABLE>
pub const TextToSpeech_LANG_COUNTRY_VAR_AVAILABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#LANG_MISSING_DATA>
pub const TextToSpeech_LANG_MISSING_DATA : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#LANG_NOT_SUPPORTED>
pub const TextToSpeech_LANG_NOT_SUPPORTED : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#QUEUE_ADD>
pub const TextToSpeech_QUEUE_ADD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#QUEUE_FLUSH>
pub const TextToSpeech_QUEUE_FLUSH : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#STOPPED>
pub const TextToSpeech_STOPPED : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#SUCCESS>
pub const TextToSpeech_SUCCESS : Int32 = 0

///|
let m_text_to_speech__add_earcon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"addEarcon", b"(Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#addEarcon(java.lang.String,%20java.lang.String)>
pub fn TextToSpeech::add_earcon(
  self : TextToSpeech,
  earcon : String,
  filename : String,
) -> Int32 {
  let args = m_text_to_speech__add_earcon.borrow_args(2)
  args.set_string(0, earcon)
  args.set_string(1, filename)
  let value = m_text_to_speech__add_earcon.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech__add_earcon.release_args()
  value
}

///|
let m_text_to_speech__add_earcon_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"addEarcon", b"(Ljava/lang/String;Ljava/io/File;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#addEarcon(java.lang.String,%20java.io.File)>
pub fn[T : @JavaIo.IsFile] TextToSpeech::add_earcon_file(
  self : TextToSpeech,
  earcon : String,
  file : T,
) -> Int32 {
  let args = m_text_to_speech__add_earcon_file.borrow_args(2)
  args.set_string(0, earcon)
  let held1 = file.as_file().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_to_speech__add_earcon_file.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech__add_earcon_file.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_to_speech__add_earcon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"addEarcon", b"(Ljava/lang/String;Ljava/lang/String;I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#addEarcon(java.lang.String,%20java.lang.String,%20int)>
pub fn TextToSpeech::add_earcon_int(
  self : TextToSpeech,
  earcon : String,
  packagename : String,
  resource_id : Int32,
) -> Int32 {
  let args = m_text_to_speech__add_earcon_int.borrow_args(3)
  args.set_string(0, earcon)
  args.set_string(1, packagename)
  args.set_i32(2, resource_id)
  let value = m_text_to_speech__add_earcon_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech__add_earcon_int.release_args()
  value
}

///|
let m_text_to_speech__add_earcon_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"addEarcon", b"(Ljava/lang/String;Landroid/net/Uri;)I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#addEarcon(java.lang.String,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] TextToSpeech::add_earcon_uri(
  self : TextToSpeech,
  earcon : String,
  uri : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_text_to_speech__add_earcon_uri.borrow_args(2)
  args.set_string(0, earcon)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_to_speech__add_earcon_uri.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech__add_earcon_uri.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn TextToSpeech::add_earcon_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_text_to_speech__add_speech : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"addSpeech", b"(Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#addSpeech(java.lang.String,%20java.lang.String)>
pub fn TextToSpeech::add_speech(
  self : TextToSpeech,
  text : String,
  filename : String,
) -> Int32 {
  let args = m_text_to_speech__add_speech.borrow_args(2)
  args.set_string(0, text)
  args.set_string(1, filename)
  let value = m_text_to_speech__add_speech.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech__add_speech.release_args()
  value
}

///|
let m_text_to_speech__add_speech_char_sequence_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"addSpeech", b"(Ljava/lang/CharSequence;Ljava/io/File;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#addSpeech(java.lang.CharSequence,%20java.io.File)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaIo.IsFile] TextToSpeech::add_speech_char_sequence_file(
  self : TextToSpeech,
  text : T0,
  file : T1,
) -> Int32 {
  let args = m_text_to_speech__add_speech_char_sequence_file.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = file.as_file().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_to_speech__add_speech_char_sequence_file.invoke_i32(
    self.0,
    args,
  )
  m_text_to_speech__add_speech_char_sequence_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_to_speech__add_speech_char_sequence_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"addSpeech", b"(Ljava/lang/CharSequence;Ljava/lang/String;I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#addSpeech(java.lang.CharSequence,%20java.lang.String,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextToSpeech::add_speech_char_sequence_string_int(
  self : TextToSpeech,
  text : T,
  packagename : String,
  resource_id : Int32,
) -> Int32 {
  let args = m_text_to_speech__add_speech_char_sequence_string_int.borrow_args(
    3,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_string(1, packagename)
  args.set_i32(2, resource_id)
  let value = m_text_to_speech__add_speech_char_sequence_string_int.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech__add_speech_char_sequence_string_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_to_speech__add_speech_char_sequence_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"addSpeech", b"(Ljava/lang/CharSequence;Landroid/net/Uri;)I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#addSpeech(java.lang.CharSequence,%20android.net.Uri)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidNet.IsUri] TextToSpeech::add_speech_char_sequence_uri(
  self : TextToSpeech,
  text : T0,
  uri : T1,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_text_to_speech__add_speech_char_sequence_uri.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_to_speech__add_speech_char_sequence_uri.invoke_i32(
    self.0,
    args,
  )
  m_text_to_speech__add_speech_char_sequence_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn TextToSpeech::add_speech_char_sequence_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_text_to_speech__add_speech_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"addSpeech", b"(Ljava/lang/String;Ljava/lang/String;I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#addSpeech(java.lang.String,%20java.lang.String,%20int)>
pub fn TextToSpeech::add_speech_int(
  self : TextToSpeech,
  text : String,
  packagename : String,
  resource_id : Int32,
) -> Int32 {
  let args = m_text_to_speech__add_speech_int.borrow_args(3)
  args.set_string(0, text)
  args.set_string(1, packagename)
  args.set_i32(2, resource_id)
  let value = m_text_to_speech__add_speech_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech__add_speech_int.release_args()
  value
}

///|
let m_text_to_speech__are_defaults_enforced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"areDefaultsEnforced", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#areDefaultsEnforced()>
pub fn TextToSpeech::are_defaults_enforced(self : TextToSpeech) -> Bool {
  let value = m_text_to_speech__are_defaults_enforced.invoke_bool_0(self.0)
  value
}

///|
let m_text_to_speech__available_languages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"getAvailableLanguages", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/util/Locale;>;
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#getAvailableLanguages()>
pub fn TextToSpeech::available_languages(
  self : TextToSpeech,
) -> @JavaUtil.Set[@JavaUtil.Locale]? {
  let value = m_text_to_speech__available_languages.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_text_to_speech__default_engine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"getDefaultEngine", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#getDefaultEngine()>
pub fn TextToSpeech::default_engine(self : TextToSpeech) -> String? {
  let value = m_text_to_speech__default_engine.invoke_string_0(self.0)
  value
}

///|
let m_text_to_speech__default_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"getDefaultLanguage", b"()Ljava/util/Locale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#getDefaultLanguage()>
pub fn TextToSpeech::default_language(self : TextToSpeech) -> @JavaUtil.Locale? {
  let value = m_text_to_speech__default_language.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_text_to_speech__default_voice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"getDefaultVoice", b"()Landroid/speech/tts/Voice;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#getDefaultVoice()>
pub fn TextToSpeech::default_voice(self : TextToSpeech) -> Voice? {
  let value = m_text_to_speech__default_voice.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Voice::from_jobject(obj))
  }
}

///|
let m_text_to_speech__engines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"getEngines", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/speech/tts/TextToSpeech$EngineInfo;>;
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#getEngines()>
pub fn TextToSpeech::engines(
  self : TextToSpeech,
) -> @JavaUtil.List[TextToSpeech_EngineInfo]? {
  let value = m_text_to_speech__engines.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_text_to_speech__get_features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"getFeatures", b"(Ljava/util/Locale;)Ljava/util/Set;",
  false,
)

///|
/// signature: (Ljava/util/Locale;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#getFeatures(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] TextToSpeech::get_features(
  self : TextToSpeech,
  locale : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_text_to_speech__get_features.invoke_obj_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_text_to_speech__is_language_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"isLanguageAvailable", b"(Ljava/util/Locale;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#isLanguageAvailable(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] TextToSpeech::is_language_available(
  self : TextToSpeech,
  loc : T,
) -> Int32 {
  let value = m_text_to_speech__is_language_available.invoke_i32_obj(
    self.0,
    loc.as_locale().as_jobject(),
  )
  value
}

///|
let m_text_to_speech__is_speaking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"isSpeaking", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#isSpeaking()>
pub fn TextToSpeech::is_speaking(self : TextToSpeech) -> Bool {
  let value = m_text_to_speech__is_speaking.invoke_bool_0(self.0)
  value
}

///|
let m_text_to_speech__language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"getLanguage", b"()Ljava/util/Locale;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#getLanguage()>
pub fn TextToSpeech::language(self : TextToSpeech) -> @JavaUtil.Locale? {
  let value = m_text_to_speech__language.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_text_to_speech__max_speech_input_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"getMaxSpeechInputLength", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#getMaxSpeechInputLength()>
pub fn TextToSpeech::max_speech_input_length() -> Int32 {
  let value = m_text_to_speech__max_speech_input_length.invoke_static_i32_0()
  value
}

///|
let m_text_to_speech__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"<init>", b"(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#TextToSpeech(android.content.Context,%20android.speech.tts.TextToSpeech.OnInitListener)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsTextToSpeech_OnInitListener] TextToSpeech::new(
  context : T0,
  listener : T1,
) -> TextToSpeech {
  let args = m_text_to_speech__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_text_to_speech_on_init_listener().as_jobject()
  args.set_obj(1, held1)
  let made = m_text_to_speech__new.invoke_new(args)
  m_text_to_speech__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TextToSpeech::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextToSpeech::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_to_speech__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"<init>", b"(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#TextToSpeech(android.content.Context,%20android.speech.tts.TextToSpeech.OnInitListener,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsTextToSpeech_OnInitListener] TextToSpeech::new_string(
  context : T0,
  listener : T1,
  engine : String,
) -> TextToSpeech {
  let args = m_text_to_speech__new_string.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_text_to_speech_on_init_listener().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, engine)
  let made = m_text_to_speech__new_string.invoke_new(args)
  args.drop_locals()
  m_text_to_speech__new_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TextToSpeech::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextToSpeech::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_to_speech__play_earcon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"playEarcon", b"(Ljava/lang/String;ILjava/util/HashMap;)I",
  false,
)

///|
/// signature: (Ljava/lang/String;ILjava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;)I
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#playEarcon(java.lang.String,%20int,%20java.util.HashMap)>
pub fn[T : @JavaUtil.IsHashMap] TextToSpeech::play_earcon(
  self : TextToSpeech,
  earcon : String,
  queue_mode : Int32,
  params : T,
) -> Int32 {
  let args = m_text_to_speech__play_earcon.borrow_args(3)
  args.set_string(0, earcon)
  args.set_i32(1, queue_mode)
  let held2 = params.as_hash_map().as_jobject()
  args.set_obj(2, held2)
  let value = m_text_to_speech__play_earcon.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech__play_earcon.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_text_to_speech__play_earcon_bundle_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"playEarcon", b"(Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#playEarcon(java.lang.String,%20int,%20android.os.Bundle,%20java.lang.String)>
pub fn[T : @AndroidOs.IsBundle] TextToSpeech::play_earcon_bundle_string(
  self : TextToSpeech,
  earcon : String,
  queue_mode : Int32,
  params : T,
  utterance_id : String,
) -> Int32 {
  let args = m_text_to_speech__play_earcon_bundle_string.borrow_args(4)
  args.set_string(0, earcon)
  args.set_i32(1, queue_mode)
  let held2 = params.as_bundle().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, utterance_id)
  let value = m_text_to_speech__play_earcon_bundle_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech__play_earcon_bundle_string.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_text_to_speech__play_silence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"playSilence", b"(JILjava/util/HashMap;)I",
  false,
)

///|
/// signature: (JILjava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;)I
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#playSilence(long,%20int,%20java.util.HashMap)>
pub fn[T : @JavaUtil.IsHashMap] TextToSpeech::play_silence(
  self : TextToSpeech,
  duration_in_ms : Int64,
  queue_mode : Int32,
  params : T,
) -> Int32 {
  let args = m_text_to_speech__play_silence.borrow_args(3)
  args.set_i64(0, duration_in_ms)
  args.set_i32(1, queue_mode)
  let held2 = params.as_hash_map().as_jobject()
  args.set_obj(2, held2)
  let value = m_text_to_speech__play_silence.invoke_i32(self.0, args)
  m_text_to_speech__play_silence.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_text_to_speech__play_silent_utterance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"playSilentUtterance", b"(JILjava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#playSilentUtterance(long,%20int,%20java.lang.String)>
pub fn TextToSpeech::play_silent_utterance(
  self : TextToSpeech,
  duration_in_ms : Int64,
  queue_mode : Int32,
  utterance_id : String,
) -> Int32 {
  let args = m_text_to_speech__play_silent_utterance.borrow_args(3)
  args.set_i64(0, duration_in_ms)
  args.set_i32(1, queue_mode)
  args.set_string(2, utterance_id)
  let value = m_text_to_speech__play_silent_utterance.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech__play_silent_utterance.release_args()
  value
}

///|
let m_text_to_speech__set_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"setAudioAttributes", b"(Landroid/media/AudioAttributes;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#setAudioAttributes(android.media.AudioAttributes)>
pub fn TextToSpeech::set_audio_attributes(
  self : TextToSpeech,
  audio_attributes : @JniRuntime.JObject,
) -> Int32 {
  let value = m_text_to_speech__set_audio_attributes.invoke_i32_obj(
    self.0,
    audio_attributes.as_jobject(),
  )
  value
}

///|
let m_text_to_speech__set_engine_by_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"setEngineByPackageName", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#setEngineByPackageName(java.lang.String)>
pub fn TextToSpeech::set_engine_by_package_name(
  self : TextToSpeech,
  engine_package_name : String,
) -> Int32 {
  let args = m_text_to_speech__set_engine_by_package_name.borrow_args(1)
  args.set_string(0, engine_package_name)
  let value = m_text_to_speech__set_engine_by_package_name.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech__set_engine_by_package_name.release_args()
  value
}

///|
let m_text_to_speech__set_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"setLanguage", b"(Ljava/util/Locale;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#setLanguage(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] TextToSpeech::set_language(
  self : TextToSpeech,
  loc : T,
) -> Int32 {
  let value = m_text_to_speech__set_language.invoke_i32_obj(
    self.0,
    loc.as_locale().as_jobject(),
  )
  value
}

///|
let m_text_to_speech__set_on_utterance_completed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"setOnUtteranceCompletedListener", b"(Landroid/speech/tts/TextToSpeech$OnUtteranceCompletedListener;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#setOnUtteranceCompletedListener(android.speech.tts.TextToSpeech.OnUtteranceCompletedListener)>
pub fn[T : IsTextToSpeech_OnUtteranceCompletedListener] TextToSpeech::set_on_utterance_completed_listener(
  self : TextToSpeech,
  listener : T,
) -> Int32 {
  let value = m_text_to_speech__set_on_utterance_completed_listener.invoke_i32_obj(
    self.0,
    listener.as_text_to_speech_on_utterance_completed_listener().as_jobject(),
  )
  value
}

///|
let m_text_to_speech__set_on_utterance_progress_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"setOnUtteranceProgressListener", b"(Landroid/speech/tts/UtteranceProgressListener;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#setOnUtteranceProgressListener(android.speech.tts.UtteranceProgressListener)>
pub fn[T : IsUtteranceProgressListener] TextToSpeech::set_on_utterance_progress_listener(
  self : TextToSpeech,
  listener : T,
) -> Int32 {
  let value = m_text_to_speech__set_on_utterance_progress_listener.invoke_i32_obj(
    self.0,
    listener.as_utterance_progress_listener().as_jobject(),
  )
  value
}

///|
let m_text_to_speech__set_pitch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"setPitch", b"(F)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#setPitch(float)>
pub fn TextToSpeech::set_pitch(self : TextToSpeech, pitch : Float) -> Int32 {
  let args = m_text_to_speech__set_pitch.borrow_args(1)
  args.set_f32(0, pitch)
  let value = m_text_to_speech__set_pitch.invoke_i32(self.0, args)
  m_text_to_speech__set_pitch.release_args()
  value
}

///|
let m_text_to_speech__set_speech_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"setSpeechRate", b"(F)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#setSpeechRate(float)>
pub fn TextToSpeech::set_speech_rate(
  self : TextToSpeech,
  speech_rate : Float,
) -> Int32 {
  let args = m_text_to_speech__set_speech_rate.borrow_args(1)
  args.set_f32(0, speech_rate)
  let value = m_text_to_speech__set_speech_rate.invoke_i32(self.0, args)
  m_text_to_speech__set_speech_rate.release_args()
  value
}

///|
let m_text_to_speech__set_voice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"setVoice", b"(Landroid/speech/tts/Voice;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#setVoice(android.speech.tts.Voice)>
pub fn[T : IsVoice] TextToSpeech::set_voice(
  self : TextToSpeech,
  voice : T,
) -> Int32 {
  let value = m_text_to_speech__set_voice.invoke_i32_obj(
    self.0,
    voice.as_voice().as_jobject(),
  )
  value
}

///|
let m_text_to_speech__shutdown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"shutdown", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#shutdown()>
pub fn TextToSpeech::shutdown(self : TextToSpeech) -> Unit {
  m_text_to_speech__shutdown.invoke_void_0(self.0)
}

///|
let m_text_to_speech__speak : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"speak", b"(Ljava/lang/String;ILjava/util/HashMap;)I",
  false,
)

///|
/// signature: (Ljava/lang/String;ILjava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;)I
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#speak(java.lang.String,%20int,%20java.util.HashMap)>
pub fn[T : @JavaUtil.IsHashMap] TextToSpeech::speak(
  self : TextToSpeech,
  text : String,
  queue_mode : Int32,
  params : T,
) -> Int32 {
  let args = m_text_to_speech__speak.borrow_args(3)
  args.set_string(0, text)
  args.set_i32(1, queue_mode)
  let held2 = params.as_hash_map().as_jobject()
  args.set_obj(2, held2)
  let value = m_text_to_speech__speak.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech__speak.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_text_to_speech__speak_char_sequence_int_bundle_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"speak", b"(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#speak(java.lang.CharSequence,%20int,%20android.os.Bundle,%20java.lang.String)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : @AndroidOs.IsBundle] TextToSpeech::speak_char_sequence_int_bundle_string(
  self : TextToSpeech,
  text : T0,
  queue_mode : Int32,
  params : T2,
  utterance_id : String,
) -> Int32 {
  let args = m_text_to_speech__speak_char_sequence_int_bundle_string.borrow_args(
    4,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, queue_mode)
  let held2 = params.as_bundle().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, utterance_id)
  let value = m_text_to_speech__speak_char_sequence_int_bundle_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech__speak_char_sequence_int_bundle_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_text_to_speech__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"stop", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#stop()>
pub fn TextToSpeech::stop(self : TextToSpeech) -> Int32 {
  let value = m_text_to_speech__stop.invoke_i32_0(self.0)
  value
}

///|
let m_text_to_speech__synthesize_to_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"synthesizeToFile", b"(Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;)I",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;Ljava/lang/String;)I
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#synthesizeToFile(java.lang.String,%20java.util.HashMap,%20java.lang.String)>
pub fn[T : @JavaUtil.IsHashMap] TextToSpeech::synthesize_to_file(
  self : TextToSpeech,
  text : String,
  params : T,
  filename : String,
) -> Int32 {
  let args = m_text_to_speech__synthesize_to_file.borrow_args(3)
  args.set_string(0, text)
  let held1 = params.as_hash_map().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, filename)
  let value = m_text_to_speech__synthesize_to_file.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech__synthesize_to_file.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_to_speech__synthesize_to_file_char_sequence_bundle_file_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"synthesizeToFile", b"(Ljava/lang/CharSequence;Landroid/os/Bundle;Ljava/io/File;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#synthesizeToFile(java.lang.CharSequence,%20android.os.Bundle,%20java.io.File,%20java.lang.String)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @AndroidOs.IsBundle,
  T2 : @JavaIo.IsFile,
] TextToSpeech::synthesize_to_file_char_sequence_bundle_file_string(
  self : TextToSpeech,
  text : T0,
  params : T1,
  file : T2,
  utterance_id : String,
) -> Int32 {
  let args = m_text_to_speech__synthesize_to_file_char_sequence_bundle_file_string.borrow_args(
    4,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = params.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let held2 = file.as_file().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, utterance_id)
  let value = m_text_to_speech__synthesize_to_file_char_sequence_bundle_file_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech__synthesize_to_file_char_sequence_bundle_file_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_text_to_speech__synthesize_to_file_char_sequence_bundle_parcel_file_descriptor_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"synthesizeToFile", b"(Ljava/lang/CharSequence;Landroid/os/Bundle;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#synthesizeToFile(java.lang.CharSequence,%20android.os.Bundle,%20android.os.ParcelFileDescriptor,%20java.lang.String)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsParcelFileDescriptor,
] TextToSpeech::synthesize_to_file_char_sequence_bundle_parcel_file_descriptor_string(
  self : TextToSpeech,
  text : T0,
  params : T1,
  file_descriptor : T2,
  utterance_id : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_text_to_speech__synthesize_to_file_char_sequence_bundle_parcel_file_descriptor_string.borrow_args(
    4,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = params.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let held2 = file_descriptor.as_parcel_file_descriptor().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, utterance_id)
  let value = m_text_to_speech__synthesize_to_file_char_sequence_bundle_parcel_file_descriptor_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech__synthesize_to_file_char_sequence_bundle_parcel_file_descriptor_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn TextToSpeech::synthesize_to_file_char_sequence_bundle_parcel_file_descriptor_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_text_to_speech__voice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"getVoice", b"()Landroid/speech/tts/Voice;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#getVoice()>
pub fn TextToSpeech::voice(self : TextToSpeech) -> Voice? {
  let value = m_text_to_speech__voice.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Voice::from_jobject(obj))
  }
}

///|
let m_text_to_speech__voices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech", b"getVoices", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Landroid/speech/tts/Voice;>;
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech#getVoices()>
pub fn TextToSpeech::voices(self : TextToSpeech) -> @JavaUtil.Set[Voice]? {
  let value = m_text_to_speech__voices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TextToSpeech::cast(obj : T) -> TextToSpeech? {
  @JniRuntime.cast(obj.as_jobject())
}

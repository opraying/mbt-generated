///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService>
/// java: android.speech.tts.TextToSpeechService
pub struct TextToSpeechService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextToSpeechService with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextToSpeechService with fn from_jobject(
  obj,
) {
  TextToSpeechService(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextToSpeechService with fn static_class_name() {
  Some(b"android/speech/tts/TextToSpeechService")
}

///|
pub impl Eq for TextToSpeechService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextToSpeechService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextToSpeechService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextToSpeechService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextToSpeechService with Eq::{equal, not_equal}

///|
pub extend TextToSpeechService with Hash::{hash_combine, hash}

///|
pub extend TextToSpeechService with Show::{output, to_string}

///|
pub impl @debug.Debug for TextToSpeechService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextToSpeechService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextToSpeechService with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextToSpeechService {
  fn as_text_to_speech_service(Self) -> TextToSpeechService
}

///|
pub impl IsTextToSpeechService for TextToSpeechService with fn as_text_to_speech_service(
  self,
) {
  self
}

///|
pub extend TextToSpeechService with IsTextToSpeechService::{
  as_text_to_speech_service,
}

///|
pub fn TextToSpeechService::as_service(
  self : TextToSpeechService,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @AndroidContent.IsComponentCallbacks for TextToSpeechService with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend TextToSpeechService with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for TextToSpeechService with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend TextToSpeechService with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for TextToSpeechService with fn as_context(
  self,
) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend TextToSpeechService with @AndroidContent.IsContext::{as_context}

///|
pub impl @AndroidContent.IsContextWrapper for TextToSpeechService with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend TextToSpeechService with @AndroidContent.IsContextWrapper::{
  as_context_wrapper,
}

///|
pub impl @JavaLang.IsObject for TextToSpeechService with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextToSpeechService with @JavaLang.IsObject::{as_object}

///|
let m_text_to_speech_service__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#TextToSpeechService()>
pub fn TextToSpeechService::new() -> TextToSpeechService {
  let made = m_text_to_speech_service__new.invoke_new_0()
  match made {
    Some(obj) => TextToSpeechService::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextToSpeechService::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_to_speech_service__on_bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onBind", b"(Landroid/content/Intent;)Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onBind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::on_bind(
  self : TextToSpeechService,
  intent : T,
) -> @AndroidOs.IBinder? {
  let value = m_text_to_speech_service__on_bind.invoke_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_text_to_speech_service__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onCreate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onCreate()>
pub fn TextToSpeechService::on_create(self : TextToSpeechService) -> Unit {
  m_text_to_speech_service__on_create.invoke_void_0(self.0)
}

///|
let m_text_to_speech_service__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onDestroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onDestroy()>
pub fn TextToSpeechService::on_destroy(self : TextToSpeechService) -> Unit {
  m_text_to_speech_service__on_destroy.invoke_void_0(self.0)
}

///|
let m_text_to_speech_service__on_get_default_voice_name_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onGetDefaultVoiceNameFor", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onGetDefaultVoiceNameFor(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn TextToSpeechService::on_get_default_voice_name_for(
  self : TextToSpeechService,
  lang : String,
  country : String,
  variant : String,
) -> String? {
  let args = m_text_to_speech_service__on_get_default_voice_name_for.borrow_args(
    3,
  )
  args.set_string(0, lang)
  args.set_string(1, country)
  args.set_string(2, variant)
  let value = m_text_to_speech_service__on_get_default_voice_name_for.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech_service__on_get_default_voice_name_for.release_args()
  value
}

///|
let m_text_to_speech_service__on_get_features_for_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onGetFeaturesForLanguage", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onGetFeaturesForLanguage(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn TextToSpeechService::on_get_features_for_language(
  self : TextToSpeechService,
  lang : String,
  country : String,
  variant : String,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let args = m_text_to_speech_service__on_get_features_for_language.borrow_args(
    3,
  )
  args.set_string(0, lang)
  args.set_string(1, country)
  args.set_string(2, variant)
  let value = m_text_to_speech_service__on_get_features_for_language.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech_service__on_get_features_for_language.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_text_to_speech_service__on_get_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onGetLanguage", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onGetLanguage()>
pub fn TextToSpeechService::on_get_language(
  self : TextToSpeechService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_text_to_speech_service__on_get_language.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_text_to_speech_service__on_get_voices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onGetVoices", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/speech/tts/Voice;>;
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onGetVoices()>
pub fn TextToSpeechService::on_get_voices(
  self : TextToSpeechService,
) -> @JavaUtil.List[Voice]? {
  let value = m_text_to_speech_service__on_get_voices.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_text_to_speech_service__on_is_language_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onIsLanguageAvailable", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onIsLanguageAvailable(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn TextToSpeechService::on_is_language_available(
  self : TextToSpeechService,
  arg0 : String,
  arg1 : String,
  arg2 : String,
) -> Int32 {
  let args = m_text_to_speech_service__on_is_language_available.borrow_args(3)
  args.set_string(0, arg0)
  args.set_string(1, arg1)
  args.set_string(2, arg2)
  let value = m_text_to_speech_service__on_is_language_available.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech_service__on_is_language_available.release_args()
  value
}

///|
let m_text_to_speech_service__on_is_valid_voice_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onIsValidVoiceName", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onIsValidVoiceName(java.lang.String)>
pub fn TextToSpeechService::on_is_valid_voice_name(
  self : TextToSpeechService,
  voice_name : String,
) -> Int32 {
  let args = m_text_to_speech_service__on_is_valid_voice_name.borrow_args(1)
  args.set_string(0, voice_name)
  let value = m_text_to_speech_service__on_is_valid_voice_name.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech_service__on_is_valid_voice_name.release_args()
  value
}

///|
let m_text_to_speech_service__on_load_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onLoadLanguage", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onLoadLanguage(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn TextToSpeechService::on_load_language(
  self : TextToSpeechService,
  arg0 : String,
  arg1 : String,
  arg2 : String,
) -> Int32 {
  let args = m_text_to_speech_service__on_load_language.borrow_args(3)
  args.set_string(0, arg0)
  args.set_string(1, arg1)
  args.set_string(2, arg2)
  let value = m_text_to_speech_service__on_load_language.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_text_to_speech_service__on_load_language.release_args()
  value
}

///|
let m_text_to_speech_service__on_load_voice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onLoadVoice", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onLoadVoice(java.lang.String)>
pub fn TextToSpeechService::on_load_voice(
  self : TextToSpeechService,
  voice_name : String,
) -> Int32 {
  let args = m_text_to_speech_service__on_load_voice.borrow_args(1)
  args.set_string(0, voice_name)
  let value = m_text_to_speech_service__on_load_voice.invoke_i32(self.0, args)
  args.drop_locals()
  m_text_to_speech_service__on_load_voice.release_args()
  value
}

///|
let m_text_to_speech_service__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onStop()>
pub fn TextToSpeechService::on_stop(self : TextToSpeechService) -> Unit {
  m_text_to_speech_service__on_stop.invoke_void_0(self.0)
}

///|
let m_text_to_speech_service__on_synthesize_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeechService", b"onSynthesizeText", b"(Landroid/speech/tts/SynthesisRequest;Landroid/speech/tts/SynthesisCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeechService#onSynthesizeText(android.speech.tts.SynthesisRequest,%20android.speech.tts.SynthesisCallback)>
pub fn[T0 : IsSynthesisRequest, T1 : IsSynthesisCallback] TextToSpeechService::on_synthesize_text(
  self : TextToSpeechService,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  m_text_to_speech_service__on_synthesize_text.invoke_void_obj_obj(
    self.0,
    arg0.as_synthesis_request().as_jobject(),
    arg1.as_synthesis_callback().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TextToSpeechService::cast(
  obj : T,
) -> TextToSpeechService? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn TextToSpeechService::base_context(
  self : TextToSpeechService,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAssets()>
pub fn TextToSpeechService::assets(
  self : TextToSpeechService,
) -> @AndroidContentRes.AssetManager {
  self.as_context_wrapper().assets()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getResources()>
pub fn TextToSpeechService::resources(
  self : TextToSpeechService,
) -> @AndroidContentRes.Resources {
  self.as_context_wrapper().resources()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn TextToSpeechService::content_resolver(
  self : TextToSpeechService,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn TextToSpeechService::main_looper(
  self : TextToSpeechService,
) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn TextToSpeechService::main_executor(
  self : TextToSpeechService,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn TextToSpeechService::application_context(
  self : TextToSpeechService,
) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setTheme(int)>
pub fn TextToSpeechService::set_theme(
  self : TextToSpeechService,
  resid : Int32,
) -> Unit {
  self.as_context_wrapper().set_theme(resid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getTheme()>
pub fn TextToSpeechService::theme(
  self : TextToSpeechService,
) -> @AndroidContentRes.Resources_Theme {
  self.as_context_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn TextToSpeechService::class_loader(
  self : TextToSpeechService,
) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn TextToSpeechService::package_name(self : TextToSpeechService) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn TextToSpeechService::op_package_name(
  self : TextToSpeechService,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn TextToSpeechService::attribution_tag(
  self : TextToSpeechService,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn TextToSpeechService::params(
  self : TextToSpeechService,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn TextToSpeechService::package_resource_path(
  self : TextToSpeechService,
) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn TextToSpeechService::package_code_path(
  self : TextToSpeechService,
) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn TextToSpeechService::get_shared_preferences(
  self : TextToSpeechService,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] TextToSpeechService::move_shared_preferences_from(
  self : TextToSpeechService,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn TextToSpeechService::delete_shared_preferences(
  self : TextToSpeechService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn TextToSpeechService::open_file_input(
  self : TextToSpeechService,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn TextToSpeechService::open_file_output(
  self : TextToSpeechService,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn TextToSpeechService::delete_file(
  self : TextToSpeechService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn TextToSpeechService::get_file_stream_path(
  self : TextToSpeechService,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn TextToSpeechService::file_list(
  self : TextToSpeechService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn TextToSpeechService::data_dir(
  self : TextToSpeechService,
) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn TextToSpeechService::files_dir(
  self : TextToSpeechService,
) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn TextToSpeechService::no_backup_files_dir(
  self : TextToSpeechService,
) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn TextToSpeechService::get_external_files_dir(
  self : TextToSpeechService,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn TextToSpeechService::get_external_files_dirs(
  self : TextToSpeechService,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn TextToSpeechService::obb_dir(
  self : TextToSpeechService,
) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn TextToSpeechService::obb_dirs(
  self : TextToSpeechService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn TextToSpeechService::cache_dir(
  self : TextToSpeechService,
) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn TextToSpeechService::code_cache_dir(
  self : TextToSpeechService,
) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn TextToSpeechService::external_cache_dir(
  self : TextToSpeechService,
) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn TextToSpeechService::external_cache_dirs(
  self : TextToSpeechService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn TextToSpeechService::external_media_dirs(
  self : TextToSpeechService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn TextToSpeechService::get_dir(
  self : TextToSpeechService,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] TextToSpeechService::move_database_from(
  self : TextToSpeechService,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn TextToSpeechService::delete_database(
  self : TextToSpeechService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn TextToSpeechService::get_database_path(
  self : TextToSpeechService,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn TextToSpeechService::database_list(
  self : TextToSpeechService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn TextToSpeechService::wallpaper(
  self : TextToSpeechService,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn TextToSpeechService::peek_wallpaper(
  self : TextToSpeechService,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn TextToSpeechService::wallpaper_desired_minimum_width(
  self : TextToSpeechService,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn TextToSpeechService::wallpaper_desired_minimum_height(
  self : TextToSpeechService,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] TextToSpeechService::set_wallpaper(
  self : TextToSpeechService,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] TextToSpeechService::set_wallpaper_input_stream(
  self : TextToSpeechService,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn TextToSpeechService::clear_wallpaper(
  self : TextToSpeechService,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::start_activity(
  self : TextToSpeechService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().start_activity(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] TextToSpeechService::start_activity_bundle(
  self : TextToSpeechService,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_context_wrapper().start_activity_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[])>
pub fn TextToSpeechService::start_activities(
  self : TextToSpeechService,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  self.as_context_wrapper().start_activities(intents)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TextToSpeechService::start_activities_bundle(
  self : TextToSpeechService,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  self.as_context_wrapper().start_activities_bundle(intents, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] TextToSpeechService::start_intent_sender(
  self : TextToSpeechService,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .start_intent_sender(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T1 : @AndroidContent.IsIntent,
  T5 : @AndroidOs.IsBundle,
] TextToSpeechService::start_intent_sender_bundle(
  self : TextToSpeechService,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T5?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .start_intent_sender_bundle(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::send_broadcast(
  self : TextToSpeechService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::send_broadcast_string(
  self : TextToSpeechService,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] TextToSpeechService::send_broadcast_string_bundle(
  self : TextToSpeechService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_broadcast_string_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::send_ordered_broadcast(
  self : TextToSpeechService,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] TextToSpeechService::send_ordered_broadcast_bundle(
  self : TextToSpeechService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] TextToSpeechService::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : TextToSpeechService,
  intent : T0,
  receiver_permission : String?,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, result_receiver, scheduler, initial_code, initial_data,
    initial_extras,
  )
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] TextToSpeechService::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : TextToSpeechService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, options, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] TextToSpeechService::send_broadcast_as_user(
  self : TextToSpeechService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] TextToSpeechService::send_broadcast_as_user_string(
  self : TextToSpeechService,
  intent : T0,
  user : T1,
  receiver_permission : String,
) -> Unit {
  self
  .as_context_wrapper()
  .send_broadcast_as_user_string(intent, user, receiver_permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] TextToSpeechService::send_ordered_broadcast_as_user(
  self : TextToSpeechService,
  intent : T0,
  user : T1,
  receiver_permission : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_as_user(
    intent, user, receiver_permission, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] TextToSpeechService::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : TextToSpeechService,
  intent : T0,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, receiver_app_op, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20int,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20java.lang.String,%20android.os.Bundle,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T4 : @AndroidContent.IsBroadcastReceiver,
  T5 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
  T8 : @AndroidOs.IsBundle,
] TextToSpeechService::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : TextToSpeechService,
  intent : T0,
  initial_code : Int32,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T4?,
  scheduler : T5?,
  initial_data : String?,
  initial_extras : T7?,
  options : T8?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
    intent, initial_code, receiver_permission, receiver_app_op, result_receiver,
    scheduler, initial_data, initial_extras, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::send_sticky_broadcast(
  self : TextToSpeechService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] TextToSpeechService::send_sticky_broadcast_bundle(
  self : TextToSpeechService,
  intent : T0,
  options : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().send_sticky_broadcast_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcast(android.content.Intent,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsBroadcastReceiver,
  T2 : @AndroidOs.IsHandler,
  T5 : @AndroidOs.IsBundle,
] TextToSpeechService::send_sticky_ordered_broadcast(
  self : TextToSpeechService,
  intent : T0,
  result_receiver : T1?,
  scheduler : T2?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T5?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast(
    intent, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::remove_sticky_broadcast(
  self : TextToSpeechService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] TextToSpeechService::send_sticky_broadcast_as_user(
  self : TextToSpeechService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] TextToSpeechService::send_sticky_ordered_broadcast_as_user(
  self : TextToSpeechService,
  intent : T0,
  user : T1,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast_as_user(
    intent, user, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] TextToSpeechService::remove_sticky_broadcast_as_user(
  self : TextToSpeechService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] TextToSpeechService::register_receiver(
  self : TextToSpeechService,
  receiver : T0?,
  filter : T1,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver(receiver, filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] TextToSpeechService::register_receiver_int(
  self : TextToSpeechService,
  receiver : T0?,
  filter : T1,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver_int(receiver, filter, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] TextToSpeechService::register_receiver_string_handler(
  self : TextToSpeechService,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler(
    receiver, filter, broadcast_permission, scheduler,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] TextToSpeechService::register_receiver_string_handler_int(
  self : TextToSpeechService,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler_int(
    receiver, filter, broadcast_permission, scheduler, flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterReceiver(android.content.BroadcastReceiver)>
pub fn[T : @AndroidContent.IsBroadcastReceiver] TextToSpeechService::unregister_receiver(
  self : TextToSpeechService,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::start_service(
  self : TextToSpeechService,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::start_foreground_service(
  self : TextToSpeechService,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::stop_service(
  self : TextToSpeechService,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] TextToSpeechService::bind_service(
  self : TextToSpeechService,
  service : T0,
  conn : T1,
  flags : Int32,
) -> Bool {
  self.as_context_wrapper().bind_service(service, conn, flags)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
] TextToSpeechService::bind_service_bind_service_flags(
  self : TextToSpeechService,
  service : T0,
  conn : T1,
  flags : T2,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags(service, conn, flags)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20int,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] TextToSpeechService::bind_service_int_executor_service_connection(
  self : TextToSpeechService,
  service : T0,
  flags : Int32,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_int_executor_service_connection(service, flags, executor, conn)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] TextToSpeechService::bind_service_bind_service_flags_executor_service_connection(
  self : TextToSpeechService,
  service : T0,
  flags : T1,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags_executor_service_connection(
    service, flags, executor, conn,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindIsolatedService(android.content.Intent,%20int,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] TextToSpeechService::bind_isolated_service(
  self : TextToSpeechService,
  service : T0,
  flags : Int32,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_isolated_service(service, flags, instance_name, executor, conn)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20int,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T3 : @AndroidOs.IsUserHandle,
] TextToSpeechService::bind_service_as_user(
  self : TextToSpeechService,
  service : T0,
  conn : T1,
  flags : Int32,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().bind_service_as_user(service, conn, flags, user)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @AndroidOs.IsUserHandle,
] TextToSpeechService::bind_service_as_user_bind_service_flags_user_handle(
  self : TextToSpeechService,
  service : T0,
  conn : T1,
  flags : T2,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_as_user_bind_service_flags_user_handle(
    service, conn, flags, user,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#updateServiceGroup(android.content.ServiceConnection,%20int,%20int)>
pub fn[T : @AndroidContent.IsServiceConnection] TextToSpeechService::update_service_group(
  self : TextToSpeechService,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] TextToSpeechService::unbind_service(
  self : TextToSpeechService,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] TextToSpeechService::start_instrumentation(
  self : TextToSpeechService,
  class_name : T0,
  profile_file : String?,
  arguments : T2?,
) -> Bool {
  self
  .as_context_wrapper()
  .start_instrumentation(class_name, profile_file, arguments)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemService(java.lang.String)>
pub fn TextToSpeechService::get_system_service(
  self : TextToSpeechService,
  name : String,
) -> @JavaLang.Object? {
  self.as_context_wrapper().get_system_service(name)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemServiceName(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TextToSpeechService::get_system_service_name(
  self : TextToSpeechService,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn TextToSpeechService::check_permission(
  self : TextToSpeechService,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn TextToSpeechService::check_calling_permission(
  self : TextToSpeechService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn TextToSpeechService::check_calling_or_self_permission(
  self : TextToSpeechService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn TextToSpeechService::check_self_permission(
  self : TextToSpeechService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn TextToSpeechService::enforce_permission(
  self : TextToSpeechService,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn TextToSpeechService::enforce_calling_permission(
  self : TextToSpeechService,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn TextToSpeechService::enforce_calling_or_self_permission(
  self : TextToSpeechService,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::grant_uri_permission(
  self : TextToSpeechService,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::revoke_uri_permission(
  self : TextToSpeechService,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::revoke_uri_permission_string_uri_int(
  self : TextToSpeechService,
  target_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self
  .as_context_wrapper()
  .revoke_uri_permission_string_uri_int(target_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::check_uri_permission(
  self : TextToSpeechService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_uri_permission(uri, pid, uid, mode_flags)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkContentUriPermissionFull(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::check_content_uri_permission_full(
  self : TextToSpeechService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_content_uri_permission_full(uri, pid, uid, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;III)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermissions(java.util.List,%20int,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] TextToSpeechService::check_uri_permissions(
  self : TextToSpeechService,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::check_calling_uri_permission(
  self : TextToSpeechService,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] TextToSpeechService::check_calling_uri_permissions(
  self : TextToSpeechService,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::check_calling_or_self_uri_permission(
  self : TextToSpeechService,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] TextToSpeechService::check_calling_or_self_uri_permissions(
  self : TextToSpeechService,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::check_uri_permission_string_string_int_int_int(
  self : TextToSpeechService,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_uri_permission_string_string_int_int_int(
    uri, read_permission, write_permission, pid, uid, mode_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::enforce_uri_permission(
  self : TextToSpeechService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission(uri, pid, uid, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::enforce_calling_uri_permission(
  self : TextToSpeechService,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::enforce_calling_or_self_uri_permission(
  self : TextToSpeechService,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] TextToSpeechService::enforce_uri_permission_string_string_int_int_int_string(
  self : TextToSpeechService,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission_string_string_int_int_int_string(
    uri, read_permission, write_permission, pid, uid, mode_flags, message,
  )
}

///|
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeSelfPermissionsOnKill(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] TextToSpeechService::revoke_self_permissions_on_kill(
  self : TextToSpeechService,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn TextToSpeechService::create_package_context(
  self : TextToSpeechService,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn TextToSpeechService::create_context_for_split(
  self : TextToSpeechService,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] TextToSpeechService::create_configuration_context(
  self : TextToSpeechService,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn TextToSpeechService::create_device_context(
  self : TextToSpeechService,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TextToSpeechService::create_window_context(
  self : TextToSpeechService,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] TextToSpeechService::create_context(
  self : TextToSpeechService,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn TextToSpeechService::create_attribution_context(
  self : TextToSpeechService,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn TextToSpeechService::attribution_source(
  self : TextToSpeechService,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn TextToSpeechService::is_restricted(self : TextToSpeechService) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn TextToSpeechService::device_id(
  self : TextToSpeechService,
) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] TextToSpeechService::register_device_id_change_listener(
  self : TextToSpeechService,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .register_device_id_change_listener(executor, listener)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterDeviceIdChangeListener(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] TextToSpeechService::unregister_device_id_change_listener(
  self : TextToSpeechService,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn TextToSpeechService::create_device_protected_storage_context(
  self : TextToSpeechService,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn TextToSpeechService::is_device_protected_storage(
  self : TextToSpeechService,
) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn TextToSpeechService::is_ui_context(
  self : TextToSpeechService,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Add a new `ComponentCallbacks` to the base application of the Context, which will be called at the same times as the ComponentCallbacks methods of activities and other components are
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] TextToSpeechService::register_component_callbacks(
  self : TextToSpeechService,
  callback : T,
) -> Unit {
  self.as_context_wrapper().register_component_callbacks(callback)
}

///|
/// Remove a `ComponentCallbacks` object that was previously registered with `#registerComponentCallbacks(ComponentCallbacks)`.
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] TextToSpeechService::unregister_component_callbacks(
  self : TextToSpeechService,
  callback : T,
) -> Unit {
  self.as_context_wrapper().unregister_component_callbacks(callback)
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn TextToSpeechService::get_text(
  self : TextToSpeechService,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn TextToSpeechService::get_string(
  self : TextToSpeechService,
  res_id : Int32,
) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn TextToSpeechService::get_string_array_object(
  self : TextToSpeechService,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn TextToSpeechService::get_color(
  self : TextToSpeechService,
  id : Int32,
) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn TextToSpeechService::get_drawable(
  self : TextToSpeechService,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn TextToSpeechService::get_color_state_list(
  self : TextToSpeechService,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn TextToSpeechService::obtain_styled_attributes(
  self : TextToSpeechService,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn TextToSpeechService::obtain_styled_attributes_int_array_int(
  self : TextToSpeechService,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] TextToSpeechService::obtain_styled_attributes_attribute_set_array_int(
  self : TextToSpeechService,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] TextToSpeechService::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : TextToSpeechService,
  set : T?,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> @AndroidContentRes.TypedArray {
  self
  .as_context()
  .obtain_styled_attributes_attribute_set_array_int_int_int(
    set, attrs, def_style_attr, def_style_res,
  )
}

///|
/// Broadcast the given intent to all interested BroadcastReceivers, allowing an array of required permissions to be enforced.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcastWithMultiplePermissions(android.content.Intent,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsIntent] TextToSpeechService::send_broadcast_with_multiple_permissions(
  self : TextToSpeechService,
  intent : T,
  receiver_permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context()
  .send_broadcast_with_multiple_permissions(intent, receiver_permissions)
}

///|
/// See `#bindIsolatedService(Intent, int, String, Executor,ServiceConnection)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindIsolatedService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] TextToSpeechService::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : TextToSpeechService,
  service : T0,
  flags : T1,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context()
  .bind_isolated_service_bind_service_flags_string_executor_service_connection(
    service, flags, instance_name, executor, conn,
  )
}

///|
/// Return the handle to a system-level service by class.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/content/Context#getSystemService(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] TextToSpeechService::get_system_service_class(
  self : TextToSpeechService,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn TextToSpeechService::revoke_self_permission_on_kill(
  self : TextToSpeechService,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}

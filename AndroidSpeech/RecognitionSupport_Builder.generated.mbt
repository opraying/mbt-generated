///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder>
/// java: android.speech.RecognitionSupport$Builder
pub struct RecognitionSupport_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecognitionSupport_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecognitionSupport_Builder with fn from_jobject(
  obj,
) {
  RecognitionSupport_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecognitionSupport_Builder with fn static_class_name() {
  Some(b"android/speech/RecognitionSupport$Builder")
}

///|
pub impl Eq for RecognitionSupport_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecognitionSupport_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecognitionSupport_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecognitionSupport_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecognitionSupport_Builder with Eq::{equal, not_equal}

///|
pub extend RecognitionSupport_Builder with Hash::{hash_combine, hash}

///|
pub extend RecognitionSupport_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RecognitionSupport_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecognitionSupport_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecognitionSupport_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecognitionSupport_Builder {
  fn as_recognition_support_builder(Self) -> RecognitionSupport_Builder
}

///|
pub impl IsRecognitionSupport_Builder for RecognitionSupport_Builder with fn as_recognition_support_builder(
  self,
) {
  self
}

///|
pub extend RecognitionSupport_Builder with IsRecognitionSupport_Builder::{
  as_recognition_support_builder,
}

///|
pub impl @JavaLang.IsObject for RecognitionSupport_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecognitionSupport_Builder with @JavaLang.IsObject::{as_object}

///|
let m_recognition_support_builder__add_installed_on_device_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport$Builder", b"addInstalledOnDeviceLanguage",
  b"(Ljava/lang/String;)Landroid/speech/RecognitionSupport$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder#addInstalledOnDeviceLanguage(java.lang.String)>
pub fn RecognitionSupport_Builder::add_installed_on_device_language(
  self : RecognitionSupport_Builder,
  value : String,
) -> RecognitionSupport_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_recognition_support_builder__add_installed_on_device_language.borrow_args(
    1,
  )
  args.set_string(0, value)
  let value = m_recognition_support_builder__add_installed_on_device_language.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_recognition_support_builder__add_installed_on_device_language.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionSupport_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionSupport_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport_Builder::add_installed_on_device_language_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support_builder__add_online_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport$Builder", b"addOnlineLanguage", b"(Ljava/lang/String;)Landroid/speech/RecognitionSupport$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder#addOnlineLanguage(java.lang.String)>
pub fn RecognitionSupport_Builder::add_online_language(
  self : RecognitionSupport_Builder,
  value : String,
) -> RecognitionSupport_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_recognition_support_builder__add_online_language.borrow_args(1)
  args.set_string(0, value)
  let value = m_recognition_support_builder__add_online_language.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_recognition_support_builder__add_online_language.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionSupport_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionSupport_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport_Builder::add_online_language_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support_builder__add_pending_on_device_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport$Builder", b"addPendingOnDeviceLanguage", b"(Ljava/lang/String;)Landroid/speech/RecognitionSupport$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder#addPendingOnDeviceLanguage(java.lang.String)>
pub fn RecognitionSupport_Builder::add_pending_on_device_language(
  self : RecognitionSupport_Builder,
  value : String,
) -> RecognitionSupport_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_recognition_support_builder__add_pending_on_device_language.borrow_args(
    1,
  )
  args.set_string(0, value)
  let value = m_recognition_support_builder__add_pending_on_device_language.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_recognition_support_builder__add_pending_on_device_language.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionSupport_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionSupport_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport_Builder::add_pending_on_device_language_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support_builder__add_supported_on_device_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport$Builder", b"addSupportedOnDeviceLanguage",
  b"(Ljava/lang/String;)Landroid/speech/RecognitionSupport$Builder;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder#addSupportedOnDeviceLanguage(java.lang.String)>
pub fn RecognitionSupport_Builder::add_supported_on_device_language(
  self : RecognitionSupport_Builder,
  value : String,
) -> RecognitionSupport_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_recognition_support_builder__add_supported_on_device_language.borrow_args(
    1,
  )
  args.set_string(0, value)
  let value = m_recognition_support_builder__add_supported_on_device_language.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_recognition_support_builder__add_supported_on_device_language.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionSupport_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionSupport_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport_Builder::add_supported_on_device_language_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport$Builder", b"build", b"()Landroid/speech/RecognitionSupport;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder#build()>
pub fn RecognitionSupport_Builder::build(
  self : RecognitionSupport_Builder,
) -> RecognitionSupport raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionSupport::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionSupport::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder#Builder()>
pub fn RecognitionSupport_Builder::new() -> RecognitionSupport_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_recognition_support_builder__new.invoke_new_0()
  match made {
    Some(obj) => RecognitionSupport_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecognitionSupport_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RecognitionSupport_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support_builder__set_installed_on_device_languages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport$Builder", b"setInstalledOnDeviceLanguages",
  b"(Ljava/util/List;)Landroid/speech/RecognitionSupport$Builder;", false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroid/speech/RecognitionSupport$Builder;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder#setInstalledOnDeviceLanguages(java.util.List)>
pub fn[T : @JavaUtil.IsList] RecognitionSupport_Builder::set_installed_on_device_languages(
  self : RecognitionSupport_Builder,
  value : T,
) -> RecognitionSupport_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support_builder__set_installed_on_device_languages.invoke_obj_obj(
    self.0,
    value.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionSupport_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionSupport_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport_Builder::set_installed_on_device_languages_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support_builder__set_online_languages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport$Builder", b"setOnlineLanguages", b"(Ljava/util/List;)Landroid/speech/RecognitionSupport$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroid/speech/RecognitionSupport$Builder;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder#setOnlineLanguages(java.util.List)>
pub fn[T : @JavaUtil.IsList] RecognitionSupport_Builder::set_online_languages(
  self : RecognitionSupport_Builder,
  value : T,
) -> RecognitionSupport_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support_builder__set_online_languages.invoke_obj_obj(
    self.0,
    value.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionSupport_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionSupport_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport_Builder::set_online_languages_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support_builder__set_pending_on_device_languages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport$Builder", b"setPendingOnDeviceLanguages", b"(Ljava/util/List;)Landroid/speech/RecognitionSupport$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroid/speech/RecognitionSupport$Builder;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder#setPendingOnDeviceLanguages(java.util.List)>
pub fn[T : @JavaUtil.IsList] RecognitionSupport_Builder::set_pending_on_device_languages(
  self : RecognitionSupport_Builder,
  value : T,
) -> RecognitionSupport_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support_builder__set_pending_on_device_languages.invoke_obj_obj(
    self.0,
    value.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionSupport_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionSupport_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport_Builder::set_pending_on_device_languages_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support_builder__set_supported_on_device_languages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport$Builder", b"setSupportedOnDeviceLanguages",
  b"(Ljava/util/List;)Landroid/speech/RecognitionSupport$Builder;", false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroid/speech/RecognitionSupport$Builder;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport.Builder#setSupportedOnDeviceLanguages(java.util.List)>
pub fn[T : @JavaUtil.IsList] RecognitionSupport_Builder::set_supported_on_device_languages(
  self : RecognitionSupport_Builder,
  value : T,
) -> RecognitionSupport_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support_builder__set_supported_on_device_languages.invoke_obj_obj(
    self.0,
    value.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionSupport_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionSupport_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport_Builder::set_supported_on_device_languages_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecognitionSupport_Builder::cast(
  obj : T,
) -> RecognitionSupport_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

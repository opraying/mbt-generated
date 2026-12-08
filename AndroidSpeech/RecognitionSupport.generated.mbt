///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport>
/// java: android.speech.RecognitionSupport
pub struct RecognitionSupport(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecognitionSupport with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecognitionSupport with fn from_jobject(obj) {
  RecognitionSupport(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecognitionSupport with fn static_class_name() {
  Some(b"android/speech/RecognitionSupport")
}

///|
pub impl Eq for RecognitionSupport with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecognitionSupport with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecognitionSupport with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecognitionSupport with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecognitionSupport with Eq::{equal, not_equal}

///|
pub extend RecognitionSupport with Hash::{hash_combine, hash}

///|
pub extend RecognitionSupport with Show::{output, to_string}

///|
pub impl @debug.Debug for RecognitionSupport with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecognitionSupport",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecognitionSupport with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecognitionSupport {
  fn as_recognition_support(Self) -> RecognitionSupport
}

///|
pub impl IsRecognitionSupport for RecognitionSupport with fn as_recognition_support(
  self,
) {
  self
}

///|
pub extend RecognitionSupport with IsRecognitionSupport::{
  as_recognition_support,
}

///|
pub impl @AndroidOs.IsParcelable for RecognitionSupport with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RecognitionSupport with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for RecognitionSupport with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecognitionSupport with @JavaLang.IsObject::{as_object}

///|
let f_recognition_support__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/speech/RecognitionSupport", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/speech/RecognitionSupport;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport#CREATOR>
pub fn RecognitionSupport::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_recognition_support__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport#describeContents()>
pub fn RecognitionSupport::describe_contents(
  self : RecognitionSupport,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn RecognitionSupport::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RecognitionSupport::equals(
  self : RecognitionSupport,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_recognition_support__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn RecognitionSupport::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport#hashCode()>
pub fn RecognitionSupport::hash_code(
  self : RecognitionSupport,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn RecognitionSupport::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support__installed_on_device_languages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport", b"getInstalledOnDeviceLanguages", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport#getInstalledOnDeviceLanguages()>
pub fn RecognitionSupport::installed_on_device_languages(
  self : RecognitionSupport,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support__installed_on_device_languages.invoke_obj_0(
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
pub fn RecognitionSupport::installed_on_device_languages_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support__online_languages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport", b"getOnlineLanguages", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport#getOnlineLanguages()>
pub fn RecognitionSupport::online_languages(
  self : RecognitionSupport,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support__online_languages.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn RecognitionSupport::online_languages_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support__pending_on_device_languages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport", b"getPendingOnDeviceLanguages", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport#getPendingOnDeviceLanguages()>
pub fn RecognitionSupport::pending_on_device_languages(
  self : RecognitionSupport,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support__pending_on_device_languages.invoke_obj_0(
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
pub fn RecognitionSupport::pending_on_device_languages_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support__supported_on_device_languages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport", b"getSupportedOnDeviceLanguages", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport#getSupportedOnDeviceLanguages()>
pub fn RecognitionSupport::supported_on_device_languages(
  self : RecognitionSupport,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support__supported_on_device_languages.invoke_obj_0(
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
pub fn RecognitionSupport::supported_on_device_languages_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport#toString()>
pub fn RecognitionSupport::to_string_(
  self : RecognitionSupport,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_recognition_support__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn RecognitionSupport::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_recognition_support__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionSupport", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionSupport#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RecognitionSupport::write_to_parcel(
  self : RecognitionSupport,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_recognition_support__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn RecognitionSupport::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecognitionSupport::cast(
  obj : T,
) -> RecognitionSupport? {
  @JniRuntime.cast(obj.as_jobject())
}

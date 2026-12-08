///|
/// This class allow applications to control granular grammatical inflection settings (such as per-app grammatical gender).
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GrammaticalInflectionManager>
/// java: android.app.GrammaticalInflectionManager
pub struct GrammaticalInflectionManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GrammaticalInflectionManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GrammaticalInflectionManager with fn from_jobject(
  obj,
) {
  GrammaticalInflectionManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for GrammaticalInflectionManager with fn static_class_name() {
  Some(b"android/app/GrammaticalInflectionManager")
}

///|
pub impl Eq for GrammaticalInflectionManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GrammaticalInflectionManager with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GrammaticalInflectionManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GrammaticalInflectionManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GrammaticalInflectionManager with Eq::{equal, not_equal}

///|
pub extend GrammaticalInflectionManager with Hash::{hash_combine, hash}

///|
pub extend GrammaticalInflectionManager with Show::{output, to_string}

///|
pub impl @debug.Debug for GrammaticalInflectionManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GrammaticalInflectionManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GrammaticalInflectionManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsGrammaticalInflectionManager {
  fn as_grammatical_inflection_manager(Self) -> GrammaticalInflectionManager
}

///|
pub impl IsGrammaticalInflectionManager for GrammaticalInflectionManager with fn as_grammatical_inflection_manager(
  self,
) {
  self
}

///|
pub extend GrammaticalInflectionManager with IsGrammaticalInflectionManager::{
  as_grammatical_inflection_manager,
}

///|
pub impl @JavaLang.IsObject for GrammaticalInflectionManager with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GrammaticalInflectionManager with @JavaLang.IsObject::{as_object}

///|
let m_grammatical_inflection_manager__application_grammatical_gender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GrammaticalInflectionManager", b"getApplicationGrammaticalGender",
  b"()I", false,
)

///|
/// Returns the current grammatical gender for the calling app.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GrammaticalInflectionManager#getApplicationGrammaticalGender()>
pub fn GrammaticalInflectionManager::application_grammatical_gender(
  self : GrammaticalInflectionManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_grammatical_inflection_manager__application_grammatical_gender.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn GrammaticalInflectionManager::application_grammatical_gender_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_grammatical_inflection_manager__set_requested_application_grammatical_gender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GrammaticalInflectionManager", b"setRequestedApplicationGrammaticalGender",
  b"(I)V", false,
)

///|
/// Sets the current grammatical gender for the calling app (keyed by package name and user ID retrieved from the calling pid).
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GrammaticalInflectionManager#setRequestedApplicationGrammaticalGender(int)>
pub fn GrammaticalInflectionManager::set_requested_application_grammatical_gender(
  self : GrammaticalInflectionManager,
  grammatical_gender : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_grammatical_inflection_manager__set_requested_application_grammatical_gender.invoke_void_i32(
    self.0,
    grammatical_gender,
  )
}

///|
pub fn GrammaticalInflectionManager::set_requested_application_grammatical_gender_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_grammatical_inflection_manager__system_grammatical_gender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GrammaticalInflectionManager", b"getSystemGrammaticalGender", b"()I",
  false,
)

///|
/// Allows privileged preloaded applications to get the system grammatical gender when set.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GrammaticalInflectionManager#getSystemGrammaticalGender()>
pub fn GrammaticalInflectionManager::system_grammatical_gender(
  self : GrammaticalInflectionManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_grammatical_inflection_manager__system_grammatical_gender.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn GrammaticalInflectionManager::system_grammatical_gender_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] GrammaticalInflectionManager::cast(
  obj : T,
) -> GrammaticalInflectionManager? {
  @JniRuntime.cast(obj.as_jobject())
}

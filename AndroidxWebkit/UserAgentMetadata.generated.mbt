///|
/// Holds user-agent metadata information and uses to generate user-agent client hints.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata>
/// java: androidx.webkit.UserAgentMetadata
pub struct UserAgentMetadata(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata with fn from_jobject(obj) {
  UserAgentMetadata(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata with fn static_class_name() {
  Some(b"androidx/webkit/UserAgentMetadata")
}

///|
pub impl Eq for UserAgentMetadata with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserAgentMetadata with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserAgentMetadata with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserAgentMetadata with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserAgentMetadata with Eq::{equal, not_equal}

///|
pub extend UserAgentMetadata with Hash::{hash_combine, hash}

///|
pub extend UserAgentMetadata with Show::{output, to_string}

///|
pub impl @debug.Debug for UserAgentMetadata with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserAgentMetadata",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserAgentMetadata with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserAgentMetadata {
  fn as_user_agent_metadata(Self) -> UserAgentMetadata
}

///|
pub impl IsUserAgentMetadata for UserAgentMetadata with fn as_user_agent_metadata(
  self,
) {
  self
}

///|
pub extend UserAgentMetadata with IsUserAgentMetadata::{as_user_agent_metadata}

///|
pub impl @JavaLang.IsObject for UserAgentMetadata with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserAgentMetadata with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#BITNESS_DEFAULT>
pub const UserAgentMetadata_BITNESS_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#FORM_FACTOR_AUTOMOTIVE>
pub const UserAgentMetadata_FORM_FACTOR_AUTOMOTIVE : String = "Automotive"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#FORM_FACTOR_DESKTOP>
pub const UserAgentMetadata_FORM_FACTOR_DESKTOP : String = "Desktop"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#FORM_FACTOR_EINK>
pub const UserAgentMetadata_FORM_FACTOR_EINK : String = "EInk"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#FORM_FACTOR_MOBILE>
pub const UserAgentMetadata_FORM_FACTOR_MOBILE : String = "Mobile"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#FORM_FACTOR_TABLET>
pub const UserAgentMetadata_FORM_FACTOR_TABLET : String = "Tablet"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#FORM_FACTOR_WATCH>
pub const UserAgentMetadata_FORM_FACTOR_WATCH : String = "Watch"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#FORM_FACTOR_XR>
pub const UserAgentMetadata_FORM_FACTOR_XR : String = "XR"

///|
let m_user_agent_metadata__architecture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"getArchitecture", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the value for the `sec-ch-ua-arch` client hint.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#getArchitecture()>
pub fn UserAgentMetadata::architecture(self : UserAgentMetadata) -> String? {
  let value = m_user_agent_metadata__architecture.invoke_string_0(self.0)
  value
}

///|
let m_user_agent_metadata__bitness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"getBitness", b"()I", false,
)

///|
/// Returns the value for the `sec-ch-ua-bitness` client hint.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#getBitness()>
pub fn UserAgentMetadata::bitness(self : UserAgentMetadata) -> Int32 {
  let value = m_user_agent_metadata__bitness.invoke_i32_0(self.0)
  value
}

///|
let m_user_agent_metadata__brand_version_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"getBrandVersionList", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the current list of user-agent brand versions which are used to populate user-agent client hints `sec-ch-ua` and `sec-ch-ua-full-version-list`.
/// signature: ()Ljava/util/List<Landroidx/webkit/UserAgentMetadata$BrandVersion;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#getBrandVersionList()>
pub fn UserAgentMetadata::brand_version_list(
  self : UserAgentMetadata,
) -> @JavaUtil.List[UserAgentMetadata_BrandVersion] {
  let value = m_user_agent_metadata__brand_version_list.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Two UserAgentMetadata objects are equal only if all the metadata values are equal.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserAgentMetadata::equals(
  self : UserAgentMetadata,
  o : T,
) -> Bool {
  let value = m_user_agent_metadata__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_user_agent_metadata__form_factors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"getFormFactors", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the value for the `sec-ch-ua-form-factors` client hint.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#getFormFactors()>
pub fn UserAgentMetadata::form_factors(
  self : UserAgentMetadata,
) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_user_agent_metadata__form_factors.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata__full_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"getFullVersion", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the value for the `sec-ch-ua-full-version` client hint.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#getFullVersion()>
pub fn UserAgentMetadata::full_version(self : UserAgentMetadata) -> String? {
  let value = m_user_agent_metadata__full_version.invoke_string_0(self.0)
  value
}

///|
let m_user_agent_metadata__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#hashCode()>
pub fn UserAgentMetadata::hash_code(self : UserAgentMetadata) -> Int32 {
  let value = m_user_agent_metadata__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_user_agent_metadata__is_mobile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"isMobile", b"()Z", false,
)

///|
/// Returns the value for the `sec-ch-ua-mobile` client hint.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#isMobile()>
pub fn UserAgentMetadata::is_mobile(self : UserAgentMetadata) -> Bool {
  let value = m_user_agent_metadata__is_mobile.invoke_bool_0(self.0)
  value
}

///|
let m_user_agent_metadata__is_wow64 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"isWow64", b"()Z", false,
)

///|
/// Returns the value for the `sec-ch-ua-wow64` client hint.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#isWow64()>
pub fn UserAgentMetadata::is_wow64(self : UserAgentMetadata) -> Bool {
  let value = m_user_agent_metadata__is_wow64.invoke_bool_0(self.0)
  value
}

///|
let m_user_agent_metadata__model : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"getModel", b"()Ljava/lang/String;", false,
)

///|
/// Returns the value for the `sec-ch-ua-model` client hint.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#getModel()>
pub fn UserAgentMetadata::model(self : UserAgentMetadata) -> String? {
  let value = m_user_agent_metadata__model.invoke_string_0(self.0)
  value
}

///|
let m_user_agent_metadata__platform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"getPlatform", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the value for the `sec-ch-ua-platform` client hint.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#getPlatform()>
pub fn UserAgentMetadata::platform(self : UserAgentMetadata) -> String? {
  let value = m_user_agent_metadata__platform.invoke_string_0(self.0)
  value
}

///|
let m_user_agent_metadata__platform_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata", b"getPlatformVersion", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the value for the `sec-ch-ua-platform-version` client hint.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata#getPlatformVersion()>
pub fn UserAgentMetadata::platform_version(self : UserAgentMetadata) -> String? {
  let value = m_user_agent_metadata__platform_version.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UserAgentMetadata::cast(
  obj : T,
) -> UserAgentMetadata? {
  @JniRuntime.cast(obj.as_jobject())
}

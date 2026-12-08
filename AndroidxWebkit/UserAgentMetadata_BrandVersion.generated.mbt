///|
/// Class that holds brand name, major version and full version.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion>
/// java: androidx.webkit.UserAgentMetadata$BrandVersion
pub struct UserAgentMetadata_BrandVersion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_BrandVersion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_BrandVersion with fn from_jobject(
  obj,
) {
  UserAgentMetadata_BrandVersion(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_BrandVersion with fn static_class_name() {
  Some(b"androidx/webkit/UserAgentMetadata$BrandVersion")
}

///|
pub impl Eq for UserAgentMetadata_BrandVersion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserAgentMetadata_BrandVersion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserAgentMetadata_BrandVersion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserAgentMetadata_BrandVersion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserAgentMetadata_BrandVersion with Eq::{equal, not_equal}

///|
pub extend UserAgentMetadata_BrandVersion with Hash::{hash_combine, hash}

///|
pub extend UserAgentMetadata_BrandVersion with Show::{output, to_string}

///|
pub impl @debug.Debug for UserAgentMetadata_BrandVersion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserAgentMetadata_BrandVersion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserAgentMetadata_BrandVersion with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserAgentMetadata_BrandVersion {
  fn as_user_agent_metadata_brand_version(Self) -> UserAgentMetadata_BrandVersion
}

///|
pub impl IsUserAgentMetadata_BrandVersion for UserAgentMetadata_BrandVersion with fn as_user_agent_metadata_brand_version(
  self,
) {
  self
}

///|
pub extend UserAgentMetadata_BrandVersion with IsUserAgentMetadata_BrandVersion::{
  as_user_agent_metadata_brand_version,
}

///|
pub impl @JavaLang.IsObject for UserAgentMetadata_BrandVersion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserAgentMetadata_BrandVersion with @JavaLang.IsObject::{as_object}

///|
let m_user_agent_metadata_brand_version__brand : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion", b"getBrand", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the brand of user-agent brand version tuple.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion#getBrand()>
pub fn UserAgentMetadata_BrandVersion::brand(
  self : UserAgentMetadata_BrandVersion,
) -> String {
  let value = m_user_agent_metadata_brand_version__brand.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_agent_metadata_brand_version__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Two BrandVersion objects are equal only if brand name, major version and full version are equal.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserAgentMetadata_BrandVersion::equals(
  self : UserAgentMetadata_BrandVersion,
  o : T,
) -> Bool {
  let value = m_user_agent_metadata_brand_version__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_user_agent_metadata_brand_version__full_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion", b"getFullVersion", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the full version of user-agent brand version tuple.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion#getFullVersion()>
pub fn UserAgentMetadata_BrandVersion::full_version(
  self : UserAgentMetadata_BrandVersion,
) -> String {
  let value = m_user_agent_metadata_brand_version__full_version.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_agent_metadata_brand_version__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion#hashCode()>
pub fn UserAgentMetadata_BrandVersion::hash_code(
  self : UserAgentMetadata_BrandVersion,
) -> Int32 {
  let value = m_user_agent_metadata_brand_version__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_user_agent_metadata_brand_version__major_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion", b"getMajorVersion", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the major version of user-agent brand version tuple.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion#getMajorVersion()>
pub fn UserAgentMetadata_BrandVersion::major_version(
  self : UserAgentMetadata_BrandVersion,
) -> String {
  let value = m_user_agent_metadata_brand_version__major_version.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_agent_metadata_brand_version__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion#toString()>
pub fn UserAgentMetadata_BrandVersion::to_string_(
  self : UserAgentMetadata_BrandVersion,
) -> String {
  let value = m_user_agent_metadata_brand_version__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserAgentMetadata_BrandVersion::cast(
  obj : T,
) -> UserAgentMetadata_BrandVersion? {
  @JniRuntime.cast(obj.as_jobject())
}

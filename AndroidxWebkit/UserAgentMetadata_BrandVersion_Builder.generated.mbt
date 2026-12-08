///|
/// Builder used to create `BrandVersion` objects.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion.Builder>
/// java: androidx.webkit.UserAgentMetadata$BrandVersion$Builder
pub struct UserAgentMetadata_BrandVersion_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_BrandVersion_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_BrandVersion_Builder with fn from_jobject(
  obj,
) {
  UserAgentMetadata_BrandVersion_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_BrandVersion_Builder with fn static_class_name() {
  Some(b"androidx/webkit/UserAgentMetadata$BrandVersion$Builder")
}

///|
pub impl Eq for UserAgentMetadata_BrandVersion_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UserAgentMetadata_BrandVersion_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserAgentMetadata_BrandVersion_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserAgentMetadata_BrandVersion_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserAgentMetadata_BrandVersion_Builder with Eq::{equal, not_equal}

///|
pub extend UserAgentMetadata_BrandVersion_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UserAgentMetadata_BrandVersion_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for UserAgentMetadata_BrandVersion_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserAgentMetadata_BrandVersion_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserAgentMetadata_BrandVersion_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserAgentMetadata_BrandVersion_Builder {
  fn as_user_agent_metadata_brand_version_builder(Self) -> UserAgentMetadata_BrandVersion_Builder
}

///|
pub impl IsUserAgentMetadata_BrandVersion_Builder for UserAgentMetadata_BrandVersion_Builder with fn as_user_agent_metadata_brand_version_builder(
  self,
) {
  self
}

///|
pub extend UserAgentMetadata_BrandVersion_Builder with IsUserAgentMetadata_BrandVersion_Builder::{
  as_user_agent_metadata_brand_version_builder,
}

///|
pub impl @JavaLang.IsObject for UserAgentMetadata_BrandVersion_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserAgentMetadata_BrandVersion_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_user_agent_metadata_brand_version_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion$Builder", b"build", b"()Landroidx/webkit/UserAgentMetadata$BrandVersion;",
  false,
)

///|
/// Builds the current brand, majorVersion and fullVersion into a BrandVersion object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion.Builder#build()>
pub fn UserAgentMetadata_BrandVersion_Builder::build(
  self : UserAgentMetadata_BrandVersion_Builder,
) -> UserAgentMetadata_BrandVersion {
  let value = m_user_agent_metadata_brand_version_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_BrandVersion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_BrandVersion::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_brand_version_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion$Builder", b"<init>", b"()V", false,
)

///|
/// Create an empty BrandVersion Builder.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion.Builder#Builder()>
pub fn UserAgentMetadata_BrandVersion_Builder::new() -> UserAgentMetadata_BrandVersion_Builder {
  let made = m_user_agent_metadata_brand_version_builder__new.invoke_new_0()
  match made {
    Some(obj) => UserAgentMetadata_BrandVersion_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_BrandVersion_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_agent_metadata_brand_version_builder__new_brand_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion$Builder", b"<init>", b"(Landroidx/webkit/UserAgentMetadata$BrandVersion;)V",
  false,
)

///|
/// Create a BrandVersion Builder from an existing BrandVersion object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion.Builder#Builder(androidx.webkit.UserAgentMetadata.BrandVersion)>
pub fn[T : IsUserAgentMetadata_BrandVersion] UserAgentMetadata_BrandVersion_Builder::new_brand_version(
  brand_version : T,
) -> UserAgentMetadata_BrandVersion_Builder {
  let made = m_user_agent_metadata_brand_version_builder__new_brand_version.invoke_new_obj(
    brand_version.as_user_agent_metadata_brand_version().as_jobject(),
  )
  match made {
    Some(obj) => UserAgentMetadata_BrandVersion_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_BrandVersion_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_user_agent_metadata_brand_version_builder__set_brand : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion$Builder", b"setBrand", b"(Ljava/lang/String;)Landroidx/webkit/UserAgentMetadata$BrandVersion$Builder;",
  false,
)

///|
/// Sets the BrandVersion's brand.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion.Builder#setBrand(java.lang.String)>
pub fn UserAgentMetadata_BrandVersion_Builder::set_brand(
  self : UserAgentMetadata_BrandVersion_Builder,
  brand : String,
) -> UserAgentMetadata_BrandVersion_Builder {
  let args = m_user_agent_metadata_brand_version_builder__set_brand.borrow_args(
    1,
  )
  args.set_string(0, brand)
  let value = m_user_agent_metadata_brand_version_builder__set_brand.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_user_agent_metadata_brand_version_builder__set_brand.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_BrandVersion_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => UserAgentMetadata_BrandVersion_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_brand_version_builder__set_full_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion$Builder", b"setFullVersion", b"(Ljava/lang/String;)Landroidx/webkit/UserAgentMetadata$BrandVersion$Builder;",
  false,
)

///|
/// Sets the BrandVersion's fullVersion.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion.Builder#setFullVersion(java.lang.String)>
pub fn UserAgentMetadata_BrandVersion_Builder::set_full_version(
  self : UserAgentMetadata_BrandVersion_Builder,
  full_version : String,
) -> UserAgentMetadata_BrandVersion_Builder {
  let args = m_user_agent_metadata_brand_version_builder__set_full_version.borrow_args(
    1,
  )
  args.set_string(0, full_version)
  let value = m_user_agent_metadata_brand_version_builder__set_full_version.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_user_agent_metadata_brand_version_builder__set_full_version.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_BrandVersion_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => UserAgentMetadata_BrandVersion_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_brand_version_builder__set_major_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$BrandVersion$Builder", b"setMajorVersion",
  b"(Ljava/lang/String;)Landroidx/webkit/UserAgentMetadata$BrandVersion$Builder;",
  false,
)

///|
/// Sets the BrandVersion's majorVersion.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.BrandVersion.Builder#setMajorVersion(java.lang.String)>
pub fn UserAgentMetadata_BrandVersion_Builder::set_major_version(
  self : UserAgentMetadata_BrandVersion_Builder,
  major_version : String,
) -> UserAgentMetadata_BrandVersion_Builder {
  let args = m_user_agent_metadata_brand_version_builder__set_major_version.borrow_args(
    1,
  )
  args.set_string(0, major_version)
  let value = m_user_agent_metadata_brand_version_builder__set_major_version.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_user_agent_metadata_brand_version_builder__set_major_version.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_BrandVersion_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => UserAgentMetadata_BrandVersion_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserAgentMetadata_BrandVersion_Builder::cast(
  obj : T,
) -> UserAgentMetadata_BrandVersion_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

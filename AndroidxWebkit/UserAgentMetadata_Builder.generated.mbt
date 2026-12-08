///|
/// Builder used to create `UserAgentMetadata` objects.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder>
/// java: androidx.webkit.UserAgentMetadata$Builder
pub struct UserAgentMetadata_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_Builder with fn from_jobject(
  obj,
) {
  UserAgentMetadata_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_Builder with fn static_class_name() {
  Some(b"androidx/webkit/UserAgentMetadata$Builder")
}

///|
pub impl Eq for UserAgentMetadata_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserAgentMetadata_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserAgentMetadata_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserAgentMetadata_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserAgentMetadata_Builder with Eq::{equal, not_equal}

///|
pub extend UserAgentMetadata_Builder with Hash::{hash_combine, hash}

///|
pub extend UserAgentMetadata_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for UserAgentMetadata_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserAgentMetadata_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserAgentMetadata_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserAgentMetadata_Builder {
  fn as_user_agent_metadata_builder(Self) -> UserAgentMetadata_Builder
}

///|
pub impl IsUserAgentMetadata_Builder for UserAgentMetadata_Builder with fn as_user_agent_metadata_builder(
  self,
) {
  self
}

///|
pub extend UserAgentMetadata_Builder with IsUserAgentMetadata_Builder::{
  as_user_agent_metadata_builder,
}

///|
pub impl @JavaLang.IsObject for UserAgentMetadata_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserAgentMetadata_Builder with @JavaLang.IsObject::{as_object}

///|
let m_user_agent_metadata_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"build", b"()Landroidx/webkit/UserAgentMetadata;",
  false,
)

///|
/// Builds the current settings into a UserAgentMetadata object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#build()>
pub fn UserAgentMetadata_Builder::build(
  self : UserAgentMetadata_Builder,
) -> UserAgentMetadata {
  let value = m_user_agent_metadata_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"<init>", b"()V", false,
)

///|
/// Create an empty UserAgentMetadata Builder.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#Builder()>
pub fn UserAgentMetadata_Builder::new() -> UserAgentMetadata_Builder {
  let made = m_user_agent_metadata_builder__new.invoke_new_0()
  match made {
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_agent_metadata_builder__new_user_agent_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"<init>", b"(Landroidx/webkit/UserAgentMetadata;)V",
  false,
)

///|
/// Create a UserAgentMetadata Builder from an existing UserAgentMetadata object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#Builder(androidx.webkit.UserAgentMetadata)>
pub fn[T : IsUserAgentMetadata] UserAgentMetadata_Builder::new_user_agent_metadata(
  ua_metadata : T,
) -> UserAgentMetadata_Builder {
  let made = m_user_agent_metadata_builder__new_user_agent_metadata.invoke_new_obj(
    ua_metadata.as_user_agent_metadata().as_jobject(),
  )
  match made {
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_agent_metadata_builder__set_architecture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"setArchitecture", b"(Ljava/lang/String;)Landroidx/webkit/UserAgentMetadata$Builder;",
  false,
)

///|
/// Sets the user-agent metadata architecture.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#setArchitecture(java.lang.String)>
pub fn UserAgentMetadata_Builder::set_architecture(
  self : UserAgentMetadata_Builder,
  architecture : String?,
) -> UserAgentMetadata_Builder {
  let args = m_user_agent_metadata_builder__set_architecture.borrow_args(1)
  args.set_string_opt(0, architecture)
  let value = m_user_agent_metadata_builder__set_architecture.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_user_agent_metadata_builder__set_architecture.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_builder__set_bitness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"setBitness", b"(I)Landroidx/webkit/UserAgentMetadata$Builder;",
  false,
)

///|
/// Sets the user-agent metadata bitness, the default value is `UserAgentMetadata#BITNESS_DEFAULT`, which indicates an empty string for `sec-ch-ua-bitness`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#setBitness(int)>
pub fn UserAgentMetadata_Builder::set_bitness(
  self : UserAgentMetadata_Builder,
  bitness : Int32,
) -> UserAgentMetadata_Builder {
  let value = m_user_agent_metadata_builder__set_bitness.invoke_obj_i32(
    self.0,
    bitness,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_builder__set_brand_version_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"setBrandVersionList", b"(Ljava/util/List;)Landroidx/webkit/UserAgentMetadata$Builder;",
  false,
)

///|
/// Sets user-agent metadata brands and their versions.
/// signature: (Ljava/util/List<Landroidx/webkit/UserAgentMetadata$BrandVersion;>;)Landroidx/webkit/UserAgentMetadata$Builder;
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#setBrandVersionList(java.util.List)>
pub fn[T : @JavaUtil.IsList] UserAgentMetadata_Builder::set_brand_version_list(
  self : UserAgentMetadata_Builder,
  brand_versions : T,
) -> UserAgentMetadata_Builder {
  let value = m_user_agent_metadata_builder__set_brand_version_list.invoke_obj_obj(
    self.0,
    brand_versions.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_builder__set_form_factors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"setFormFactors", b"(Ljava/util/List;)Landroidx/webkit/UserAgentMetadata$Builder;",
  false,
)

///|
/// Sets the user-agent metadata form factors.
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/webkit/UserAgentMetadata$Builder;
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#setFormFactors(java.util.List)>
pub fn[T : @JavaUtil.IsList] UserAgentMetadata_Builder::set_form_factors(
  self : UserAgentMetadata_Builder,
  form_factors : T,
) -> UserAgentMetadata_Builder {
  let value = m_user_agent_metadata_builder__set_form_factors.invoke_obj_obj(
    self.0,
    form_factors.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_builder__set_full_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"setFullVersion", b"(Ljava/lang/String;)Landroidx/webkit/UserAgentMetadata$Builder;",
  false,
)

///|
/// Sets the user-agent metadata full version.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#setFullVersion(java.lang.String)>
pub fn UserAgentMetadata_Builder::set_full_version(
  self : UserAgentMetadata_Builder,
  full_version : String?,
) -> UserAgentMetadata_Builder {
  let args = m_user_agent_metadata_builder__set_full_version.borrow_args(1)
  args.set_string_opt(0, full_version)
  let value = m_user_agent_metadata_builder__set_full_version.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_user_agent_metadata_builder__set_full_version.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_builder__set_mobile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"setMobile", b"(Z)Landroidx/webkit/UserAgentMetadata$Builder;",
  false,
)

///|
/// Sets the user-agent metadata mobile, the default value is true.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#setMobile(boolean)>
pub fn UserAgentMetadata_Builder::set_mobile(
  self : UserAgentMetadata_Builder,
  mobile : Bool,
) -> UserAgentMetadata_Builder {
  let args = m_user_agent_metadata_builder__set_mobile.borrow_args(1)
  args.set_bool(0, mobile)
  let value = m_user_agent_metadata_builder__set_mobile.invoke_obj(self.0, args)
  m_user_agent_metadata_builder__set_mobile.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_builder__set_model : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"setModel", b"(Ljava/lang/String;)Landroidx/webkit/UserAgentMetadata$Builder;",
  false,
)

///|
/// Sets the user-agent metadata model.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#setModel(java.lang.String)>
pub fn UserAgentMetadata_Builder::set_model(
  self : UserAgentMetadata_Builder,
  model : String?,
) -> UserAgentMetadata_Builder {
  let args = m_user_agent_metadata_builder__set_model.borrow_args(1)
  args.set_string_opt(0, model)
  let value = m_user_agent_metadata_builder__set_model.invoke_obj(self.0, args)
  args.drop_locals()
  m_user_agent_metadata_builder__set_model.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_builder__set_platform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"setPlatform", b"(Ljava/lang/String;)Landroidx/webkit/UserAgentMetadata$Builder;",
  false,
)

///|
/// Sets the user-agent metadata platform.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#setPlatform(java.lang.String)>
pub fn UserAgentMetadata_Builder::set_platform(
  self : UserAgentMetadata_Builder,
  platform : String?,
) -> UserAgentMetadata_Builder {
  let args = m_user_agent_metadata_builder__set_platform.borrow_args(1)
  args.set_string_opt(0, platform)
  let value = m_user_agent_metadata_builder__set_platform.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_user_agent_metadata_builder__set_platform.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_builder__set_platform_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"setPlatformVersion", b"(Ljava/lang/String;)Landroidx/webkit/UserAgentMetadata$Builder;",
  false,
)

///|
/// Sets the user-agent metadata platform version.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#setPlatformVersion(java.lang.String)>
pub fn UserAgentMetadata_Builder::set_platform_version(
  self : UserAgentMetadata_Builder,
  platform_version : String?,
) -> UserAgentMetadata_Builder {
  let args = m_user_agent_metadata_builder__set_platform_version.borrow_args(1)
  args.set_string_opt(0, platform_version)
  let value = m_user_agent_metadata_builder__set_platform_version.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_user_agent_metadata_builder__set_platform_version.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_user_agent_metadata_builder__set_wow64 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/UserAgentMetadata$Builder", b"setWow64", b"(Z)Landroidx/webkit/UserAgentMetadata$Builder;",
  false,
)

///|
/// Sets the user-agent metadata wow64, the default is false.
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.Builder#setWow64(boolean)>
pub fn UserAgentMetadata_Builder::set_wow64(
  self : UserAgentMetadata_Builder,
  wow64 : Bool,
) -> UserAgentMetadata_Builder {
  let args = m_user_agent_metadata_builder__set_wow64.borrow_args(1)
  args.set_bool(0, wow64)
  let value = m_user_agent_metadata_builder__set_wow64.invoke_obj(self.0, args)
  m_user_agent_metadata_builder__set_wow64.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserAgentMetadata_Builder::cast(
  obj : T,
) -> UserAgentMetadata_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

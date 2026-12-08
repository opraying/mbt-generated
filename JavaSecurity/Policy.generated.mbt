///|
/// Docs: <https://developer.android.com/reference/java/security/Policy>
/// java: java.security.Policy
pub struct Policy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Policy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Policy with fn from_jobject(obj) {
  Policy(obj)
}

///|
pub impl @JniRuntime.JavaObject for Policy with fn static_class_name() {
  Some(b"java/security/Policy")
}

///|
pub impl Eq for Policy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Policy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Policy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Policy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Policy with Eq::{equal, not_equal}

///|
pub extend Policy with Hash::{hash_combine, hash}

///|
pub extend Policy with Show::{output, to_string}

///|
pub impl @debug.Debug for Policy with fn to_repr(self) {
  @debug.Repr::opaque_("Policy", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Policy with @debug.Debug::{to_repr}

///|
pub(open) trait IsPolicy {
  fn as_policy(Self) -> Policy
}

///|
pub impl IsPolicy for Policy with fn as_policy(self) {
  self
}

///|
pub extend Policy with IsPolicy::{as_policy}

///|
pub fn Policy::as_object(self : Policy) -> @JniRuntime.JObject {
  self.0
}

///|
let f_policy__unsupported_empty_collection : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/Policy", b"UNSUPPORTED_EMPTY_COLLECTION", b"Ljava/security/PermissionCollection;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#UNSUPPORTED_EMPTY_COLLECTION>
pub fn Policy::get_unsupported_empty_collection() -> PermissionCollection? {
  match f_policy__unsupported_empty_collection.get_static_obj() {
    None => None
    Some(obj) => Some(PermissionCollection::from_jobject(obj))
  }
}

///|
let m_policy__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"getInstance", b"(Ljava/lang/String;Ljava/security/Policy$Parameters;)Ljava/security/Policy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#getInstance(java.lang.String,%20java.security.Policy.Parameters)>
pub fn[T : IsPolicy_Parameters] Policy::get_instance(
  type_ : String,
  params : T,
) -> Policy? raise @JniRuntime.JniError {
  let args = m_policy__get_instance.borrow_args(2)
  args.set_string(0, type_)
  let held1 = params.as_policy_parameters().as_jobject()
  args.set_obj(1, held1)
  let value = m_policy__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_policy__get_instance.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Policy::from_jobject(obj))
  }
}

///|
let m_policy__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"getInstance", b"(Ljava/lang/String;Ljava/security/Policy$Parameters;Ljava/security/Provider;)Ljava/security/Policy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#getInstance(java.lang.String,%20java.security.Policy.Parameters,%20java.security.Provider)>
pub fn[T1 : IsPolicy_Parameters, T2 : IsProvider] Policy::get_instance_provider(
  type_ : String,
  params : T1,
  provider : T2,
) -> Policy? raise @JniRuntime.JniError {
  let args = m_policy__get_instance_provider.borrow_args(3)
  args.set_string(0, type_)
  let held1 = params.as_policy_parameters().as_jobject()
  args.set_obj(1, held1)
  let held2 = provider.as_provider().as_jobject()
  args.set_obj(2, held2)
  let value = m_policy__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_policy__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Policy::from_jobject(obj))
  }
}

///|
let m_policy__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"getInstance", b"(Ljava/lang/String;Ljava/security/Policy$Parameters;Ljava/lang/String;)Ljava/security/Policy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#getInstance(java.lang.String,%20java.security.Policy.Parameters,%20java.lang.String)>
pub fn[T : IsPolicy_Parameters] Policy::get_instance_string(
  type_ : String,
  params : T,
  provider : String,
) -> Policy? raise @JniRuntime.JniError {
  let args = m_policy__get_instance_string.borrow_args(3)
  args.set_string(0, type_)
  let held1 = params.as_policy_parameters().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, provider)
  let value = m_policy__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_policy__get_instance_string.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Policy::from_jobject(obj))
  }
}

///|
let m_policy__get_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"getPermissions", b"(Ljava/security/CodeSource;)Ljava/security/PermissionCollection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#getPermissions(java.security.CodeSource)>
pub fn[T : IsCodeSource] Policy::get_permissions(
  self : Policy,
  codesource : T,
) -> PermissionCollection? {
  let value = m_policy__get_permissions.invoke_obj_obj(
    self.0,
    codesource.as_code_source().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PermissionCollection::from_jobject(obj))
  }
}

///|
let m_policy__get_permissions_protection_domain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"getPermissions", b"(Ljava/security/ProtectionDomain;)Ljava/security/PermissionCollection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#getPermissions(java.security.ProtectionDomain)>
pub fn[T : IsProtectionDomain] Policy::get_permissions_protection_domain(
  self : Policy,
  domain : T,
) -> PermissionCollection? {
  let value = m_policy__get_permissions_protection_domain.invoke_obj_obj(
    self.0,
    domain.as_protection_domain().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PermissionCollection::from_jobject(obj))
  }
}

///|
let m_policy__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"getType", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#getType()>
pub fn Policy::get_type(self : Policy) -> String? {
  let value = m_policy__get_type.invoke_string_0(self.0)
  value
}

///|
let m_policy__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"implies", b"(Ljava/security/ProtectionDomain;Ljava/security/Permission;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#implies(java.security.ProtectionDomain,%20java.security.Permission)>
pub fn[T0 : IsProtectionDomain, T1 : IsPermission] Policy::implies(
  self : Policy,
  domain : T0,
  permission : T1,
) -> Bool {
  let args = m_policy__implies.borrow_args(2)
  let held0 = domain.as_protection_domain().as_jobject()
  args.set_obj(0, held0)
  let held1 = permission.as_permission().as_jobject()
  args.set_obj(1, held1)
  let value = m_policy__implies.invoke_bool(self.0, args)
  m_policy__implies.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_policy__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#Policy()>
pub fn Policy::new() -> Policy {
  let made = m_policy__new.invoke_new_0()
  match made {
    Some(obj) => Policy::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Policy::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_policy__parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"getParameters", b"()Ljava/security/Policy$Parameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#getParameters()>
pub fn Policy::parameters(self : Policy) -> Policy_Parameters? {
  let value = m_policy__parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Policy_Parameters::from_jobject(obj))
  }
}

///|
let m_policy__policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"getPolicy", b"()Ljava/security/Policy;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#getPolicy()>
pub fn Policy::policy() -> Policy? {
  let value = m_policy__policy.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Policy::from_jobject(obj))
  }
}

///|
let m_policy__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"getProvider", b"()Ljava/security/Provider;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#getProvider()>
pub fn Policy::provider(self : Policy) -> Provider? {
  let value = m_policy__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Provider::from_jobject(obj))
  }
}

///|
let m_policy__refresh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"refresh", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#refresh()>
pub fn Policy::refresh(self : Policy) -> Unit {
  m_policy__refresh.invoke_void_0(self.0)
}

///|
let m_policy__set_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Policy", b"setPolicy", b"(Ljava/security/Policy;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Policy#setPolicy(java.security.Policy)>
pub fn[T : IsPolicy] Policy::set_policy(p : T) -> Unit {
  m_policy__set_policy.invoke_static_void_obj(p.as_policy().as_jobject())
}

///|
pub fn[T : @JniRuntime.JavaObject] Policy::cast(obj : T) -> Policy? {
  @JniRuntime.cast(obj.as_jobject())
}

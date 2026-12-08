///|
/// Docs: <https://developer.android.com/reference/java/security/ProtectionDomain>
/// java: java.security.ProtectionDomain
pub struct ProtectionDomain(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProtectionDomain with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProtectionDomain with fn from_jobject(obj) {
  ProtectionDomain(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProtectionDomain with fn static_class_name() {
  Some(b"java/security/ProtectionDomain")
}

///|
pub impl Eq for ProtectionDomain with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProtectionDomain with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProtectionDomain with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProtectionDomain with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProtectionDomain with Eq::{equal, not_equal}

///|
pub extend ProtectionDomain with Hash::{hash_combine, hash}

///|
pub extend ProtectionDomain with Show::{output, to_string}

///|
pub impl @debug.Debug for ProtectionDomain with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProtectionDomain",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProtectionDomain with @debug.Debug::{to_repr}

///|
pub(open) trait IsProtectionDomain {
  fn as_protection_domain(Self) -> ProtectionDomain
}

///|
pub impl IsProtectionDomain for ProtectionDomain with fn as_protection_domain(
  self,
) {
  self
}

///|
pub extend ProtectionDomain with IsProtectionDomain::{as_protection_domain}

///|
pub fn ProtectionDomain::as_object(
  self : ProtectionDomain,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_protection_domain__class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProtectionDomain", b"getClassLoader", b"()Ljava/lang/ClassLoader;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProtectionDomain#getClassLoader()>
pub fn ProtectionDomain::class_loader(
  self : ProtectionDomain,
) -> @JniRuntime.JObject? {
  let value = m_protection_domain__class_loader.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_protection_domain__code_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProtectionDomain", b"getCodeSource", b"()Ljava/security/CodeSource;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProtectionDomain#getCodeSource()>
pub fn ProtectionDomain::code_source(self : ProtectionDomain) -> CodeSource? {
  let value = m_protection_domain__code_source.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CodeSource::from_jobject(obj))
  }
}

///|
let m_protection_domain__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProtectionDomain", b"implies", b"(Ljava/security/Permission;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProtectionDomain#implies(java.security.Permission)>
pub fn[T : IsPermission] ProtectionDomain::implies(
  self : ProtectionDomain,
  permission : T,
) -> Bool {
  let value = m_protection_domain__implies.invoke_bool_obj(
    self.0,
    permission.as_permission().as_jobject(),
  )
  value
}

///|
let m_protection_domain__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProtectionDomain", b"<init>", b"(Ljava/security/CodeSource;Ljava/security/PermissionCollection;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProtectionDomain#ProtectionDomain(java.security.CodeSource,%20java.security.PermissionCollection)>
pub fn[T0 : IsCodeSource, T1 : IsPermissionCollection] ProtectionDomain::new(
  codesource : T0,
  permissions : T1,
) -> ProtectionDomain {
  let args = m_protection_domain__new.borrow_args(2)
  let held0 = codesource.as_code_source().as_jobject()
  args.set_obj(0, held0)
  let held1 = permissions.as_permission_collection().as_jobject()
  args.set_obj(1, held1)
  let made = m_protection_domain__new.invoke_new(args)
  m_protection_domain__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ProtectionDomain::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProtectionDomain::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_protection_domain__new_class_loader_array_principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProtectionDomain", b"<init>", b"(Ljava/security/CodeSource;Ljava/security/PermissionCollection;Ljava/lang/ClassLoader;[Ljava/security/Principal;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProtectionDomain#ProtectionDomain(java.security.CodeSource,%20java.security.PermissionCollection,%20java.lang.ClassLoader,%20java.security.Principal[])>
pub fn[T0 : IsCodeSource, T1 : IsPermissionCollection] ProtectionDomain::new_class_loader_array_principal(
  codesource : T0,
  permissions : T1,
  classloader : @JniRuntime.JObject,
  principals : @JniRuntime.JObjectArray[Principal],
) -> ProtectionDomain {
  let args = m_protection_domain__new_class_loader_array_principal.borrow_args(
    4,
  )
  let held0 = codesource.as_code_source().as_jobject()
  args.set_obj(0, held0)
  let held1 = permissions.as_permission_collection().as_jobject()
  args.set_obj(1, held1)
  let held2 = classloader.as_jobject()
  args.set_obj(2, held2)
  let held3 = principals.as_jobject()
  args.set_obj(3, held3)
  let made = m_protection_domain__new_class_loader_array_principal.invoke_new(
    args,
  )
  m_protection_domain__new_class_loader_array_principal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ProtectionDomain::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProtectionDomain::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_protection_domain__permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProtectionDomain", b"getPermissions", b"()Ljava/security/PermissionCollection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProtectionDomain#getPermissions()>
pub fn ProtectionDomain::permissions(
  self : ProtectionDomain,
) -> PermissionCollection? {
  let value = m_protection_domain__permissions.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PermissionCollection::from_jobject(obj))
  }
}

///|
let m_protection_domain__principals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProtectionDomain", b"getPrincipals", b"()[Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProtectionDomain#getPrincipals()>
pub fn ProtectionDomain::principals(
  self : ProtectionDomain,
) -> @JniRuntime.JObjectArray[Principal]? {
  let value = m_protection_domain__principals.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProtectionDomain::cast(
  obj : T,
) -> ProtectionDomain? {
  @JniRuntime.cast(obj.as_jobject())
}

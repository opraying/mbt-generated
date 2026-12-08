///|
/// Docs: <https://developer.android.com/reference/java/security/PolicySpi>
/// java: java.security.PolicySpi
pub struct PolicySpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PolicySpi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PolicySpi with fn from_jobject(obj) {
  PolicySpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for PolicySpi with fn static_class_name() {
  Some(b"java/security/PolicySpi")
}

///|
pub impl Eq for PolicySpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PolicySpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PolicySpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PolicySpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PolicySpi with Eq::{equal, not_equal}

///|
pub extend PolicySpi with Hash::{hash_combine, hash}

///|
pub extend PolicySpi with Show::{output, to_string}

///|
pub impl @debug.Debug for PolicySpi with fn to_repr(self) {
  @debug.Repr::opaque_("PolicySpi", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PolicySpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsPolicySpi {
  fn as_policy_spi(Self) -> PolicySpi
}

///|
pub impl IsPolicySpi for PolicySpi with fn as_policy_spi(self) {
  self
}

///|
pub extend PolicySpi with IsPolicySpi::{as_policy_spi}

///|
pub fn PolicySpi::as_object(self : PolicySpi) -> @JniRuntime.JObject {
  self.0
}

///|
let m_policy_spi__engine_get_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PolicySpi", b"engineGetPermissions", b"(Ljava/security/CodeSource;)Ljava/security/PermissionCollection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PolicySpi#engineGetPermissions(java.security.CodeSource)>
pub fn[T : IsCodeSource] PolicySpi::engine_get_permissions(
  self : PolicySpi,
  codesource : T,
) -> PermissionCollection? {
  let value = m_policy_spi__engine_get_permissions.invoke_obj_obj(
    self.0,
    codesource.as_code_source().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PermissionCollection::from_jobject(obj))
  }
}

///|
let m_policy_spi__engine_get_permissions_protection_domain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PolicySpi", b"engineGetPermissions", b"(Ljava/security/ProtectionDomain;)Ljava/security/PermissionCollection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PolicySpi#engineGetPermissions(java.security.ProtectionDomain)>
pub fn[T : IsProtectionDomain] PolicySpi::engine_get_permissions_protection_domain(
  self : PolicySpi,
  domain : T,
) -> PermissionCollection? {
  let value = m_policy_spi__engine_get_permissions_protection_domain.invoke_obj_obj(
    self.0,
    domain.as_protection_domain().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PermissionCollection::from_jobject(obj))
  }
}

///|
let m_policy_spi__engine_implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PolicySpi", b"engineImplies", b"(Ljava/security/ProtectionDomain;Ljava/security/Permission;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PolicySpi#engineImplies(java.security.ProtectionDomain,%20java.security.Permission)>
pub fn[T0 : IsProtectionDomain, T1 : IsPermission] PolicySpi::engine_implies(
  self : PolicySpi,
  arg0 : T0,
  arg1 : T1,
) -> Bool {
  let args = m_policy_spi__engine_implies.borrow_args(2)
  let held0 = arg0.as_protection_domain().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_permission().as_jobject()
  args.set_obj(1, held1)
  let value = m_policy_spi__engine_implies.invoke_bool(self.0, args)
  m_policy_spi__engine_implies.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_policy_spi__engine_refresh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PolicySpi", b"engineRefresh", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PolicySpi#engineRefresh()>
pub fn PolicySpi::engine_refresh(self : PolicySpi) -> Unit {
  m_policy_spi__engine_refresh.invoke_void_0(self.0)
}

///|
let m_policy_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PolicySpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PolicySpi#PolicySpi()>
pub fn PolicySpi::new() -> PolicySpi {
  let made = m_policy_spi__new.invoke_new_0()
  match made {
    Some(obj) => PolicySpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PolicySpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PolicySpi::cast(obj : T) -> PolicySpi? {
  @JniRuntime.cast(obj.as_jobject())
}

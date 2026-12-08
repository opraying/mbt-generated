///|
/// Docs: <https://developer.android.com/reference/java/security/AccessControlContext>
/// java: java.security.AccessControlContext
pub struct AccessControlContext(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessControlContext with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessControlContext with fn from_jobject(
  obj,
) {
  AccessControlContext(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessControlContext with fn static_class_name() {
  Some(b"java/security/AccessControlContext")
}

///|
pub impl Eq for AccessControlContext with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessControlContext with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessControlContext with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessControlContext with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessControlContext with Eq::{equal, not_equal}

///|
pub extend AccessControlContext with Hash::{hash_combine, hash}

///|
pub extend AccessControlContext with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessControlContext with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessControlContext",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessControlContext with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessControlContext {
  fn as_access_control_context(Self) -> AccessControlContext
}

///|
pub impl IsAccessControlContext for AccessControlContext with fn as_access_control_context(
  self,
) {
  self
}

///|
pub extend AccessControlContext with IsAccessControlContext::{
  as_access_control_context,
}

///|
pub fn AccessControlContext::as_object(
  self : AccessControlContext,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_access_control_context__check_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessControlContext", b"checkPermission", b"(Ljava/security/Permission;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AccessControlContext#checkPermission(java.security.Permission)>
pub fn[T : IsPermission] AccessControlContext::check_permission(
  self : AccessControlContext,
  perm : T,
) -> Unit {
  m_access_control_context__check_permission.invoke_void_obj(
    self.0,
    perm.as_permission().as_jobject(),
  )
}

///|
let m_access_control_context__domain_combiner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessControlContext", b"getDomainCombiner", b"()Ljava/security/DomainCombiner;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AccessControlContext#getDomainCombiner()>
pub fn AccessControlContext::domain_combiner(
  self : AccessControlContext,
) -> DomainCombiner? {
  let value = m_access_control_context__domain_combiner.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DomainCombiner::from_jobject(obj))
  }
}

///|
let m_access_control_context__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessControlContext", b"<init>", b"([Ljava/security/ProtectionDomain;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AccessControlContext#AccessControlContext(java.security.ProtectionDomain[])>
pub fn AccessControlContext::new(
  context : @JniRuntime.JObjectArray[ProtectionDomain],
) -> AccessControlContext {
  let made = m_access_control_context__new.invoke_new_obj(context.as_jobject())
  match made {
    Some(obj) => AccessControlContext::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessControlContext::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_access_control_context__new_access_control_context_domain_combiner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessControlContext", b"<init>", b"(Ljava/security/AccessControlContext;Ljava/security/DomainCombiner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AccessControlContext#AccessControlContext(java.security.AccessControlContext,%20java.security.DomainCombiner)>
pub fn[T0 : IsAccessControlContext, T1 : IsDomainCombiner] AccessControlContext::new_access_control_context_domain_combiner(
  acc : T0,
  combiner : T1,
) -> AccessControlContext {
  let args = m_access_control_context__new_access_control_context_domain_combiner.borrow_args(
    2,
  )
  let held0 = acc.as_access_control_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = combiner.as_domain_combiner().as_jobject()
  args.set_obj(1, held1)
  let made = m_access_control_context__new_access_control_context_domain_combiner.invoke_new(
    args,
  )
  m_access_control_context__new_access_control_context_domain_combiner.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AccessControlContext::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessControlContext::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessControlContext::cast(
  obj : T,
) -> AccessControlContext? {
  @JniRuntime.cast(obj.as_jobject())
}

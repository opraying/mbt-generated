///|
/// Docs: <https://developer.android.com/reference/java/security/AccessController>
/// java: java.security.AccessController
pub struct AccessController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessController with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessController with fn from_jobject(obj) {
  AccessController(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessController with fn static_class_name() {
  Some(b"java/security/AccessController")
}

///|
pub impl Eq for AccessController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessController with Eq::{equal, not_equal}

///|
pub extend AccessController with Hash::{hash_combine, hash}

///|
pub extend AccessController with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessController with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessController {
  fn as_access_controller(Self) -> AccessController
}

///|
pub impl IsAccessController for AccessController with fn as_access_controller(
  self,
) {
  self
}

///|
pub extend AccessController with IsAccessController::{as_access_controller}

///|
pub fn AccessController::as_object(
  self : AccessController,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_access_controller__check_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessController", b"checkPermission", b"(Ljava/security/Permission;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AccessController#checkPermission(java.security.Permission)>
pub fn[T : IsPermission] AccessController::check_permission(perm : T) -> Unit {
  m_access_controller__check_permission.invoke_static_void_obj(
    perm.as_permission().as_jobject(),
  )
}

///|
let m_access_controller__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessController", b"getContext", b"()Ljava/security/AccessControlContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AccessController#getContext()>
pub fn AccessController::context() -> AccessControlContext? {
  let value = m_access_controller__context.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(AccessControlContext::from_jobject(obj))
  }
}

///|
let m_access_controller__do_privileged : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessController", b"doPrivileged", b"(Ljava/security/PrivilegedAction;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/security/PrivilegedAction<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/security/AccessController#doPrivileged(java.security.PrivilegedAction)>
pub fn[T : @JniRuntime.JavaObject] AccessController::do_privileged(
  action : PrivilegedAction[T],
) -> T? {
  let value = m_access_controller__do_privileged.invoke_static_obj_obj(
    action.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_access_controller__do_privileged_access_control_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessController", b"doPrivileged", b"(Ljava/security/PrivilegedAction;Ljava/security/AccessControlContext;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/security/PrivilegedAction<TT;>;Ljava/security/AccessControlContext;)TT;
/// Docs: <https://developer.android.com/reference/java/security/AccessController#doPrivileged(java.security.PrivilegedAction,%20java.security.AccessControlContext)>
pub fn[T : @JniRuntime.JavaObject, W : IsAccessControlContext] AccessController::do_privileged_access_control_context(
  action : PrivilegedAction[T],
  context : W,
) -> T? {
  let args = m_access_controller__do_privileged_access_control_context.borrow_args(
    2,
  )
  let held0 = action.as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_access_control_context().as_jobject()
  args.set_obj(1, held1)
  let value = m_access_controller__do_privileged_access_control_context.invoke_static_obj(
    args,
  )
  m_access_controller__do_privileged_access_control_context.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_access_controller__do_privileged_privileged_exception_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessController", b"doPrivileged", b"(Ljava/security/PrivilegedExceptionAction;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/security/PrivilegedExceptionAction<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/security/AccessController#doPrivileged(java.security.PrivilegedExceptionAction)>
pub fn[T : @JniRuntime.JavaObject] AccessController::do_privileged_privileged_exception_action(
  action : PrivilegedExceptionAction[T],
) -> T? raise @JniRuntime.JniError {
  let value = m_access_controller__do_privileged_privileged_exception_action.invoke_static_obj_obj(
    action.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_access_controller__do_privileged_privileged_exception_action_access_control_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessController", b"doPrivileged", b"(Ljava/security/PrivilegedExceptionAction;Ljava/security/AccessControlContext;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/security/PrivilegedExceptionAction<TT;>;Ljava/security/AccessControlContext;)TT;
/// Docs: <https://developer.android.com/reference/java/security/AccessController#doPrivileged(java.security.PrivilegedExceptionAction,%20java.security.AccessControlContext)>
pub fn[T : @JniRuntime.JavaObject, W : IsAccessControlContext] AccessController::do_privileged_privileged_exception_action_access_control_context(
  action : PrivilegedExceptionAction[T],
  context : W,
) -> T? raise @JniRuntime.JniError {
  let args = m_access_controller__do_privileged_privileged_exception_action_access_control_context.borrow_args(
    2,
  )
  let held0 = action.as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_access_control_context().as_jobject()
  args.set_obj(1, held1)
  let value = m_access_controller__do_privileged_privileged_exception_action_access_control_context.invoke_static_obj(
    args,
  )
  m_access_controller__do_privileged_privileged_exception_action_access_control_context.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_access_controller__do_privileged_with_combiner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessController", b"doPrivilegedWithCombiner", b"(Ljava/security/PrivilegedAction;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/security/PrivilegedAction<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/security/AccessController#doPrivilegedWithCombiner(java.security.PrivilegedAction)>
pub fn[T : @JniRuntime.JavaObject] AccessController::do_privileged_with_combiner(
  action : PrivilegedAction[T],
) -> T? {
  let value = m_access_controller__do_privileged_with_combiner.invoke_static_obj_obj(
    action.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_access_controller__do_privileged_with_combiner_privileged_exception_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessController", b"doPrivilegedWithCombiner", b"(Ljava/security/PrivilegedExceptionAction;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/security/PrivilegedExceptionAction<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/security/AccessController#doPrivilegedWithCombiner(java.security.PrivilegedExceptionAction)>
pub fn[T : @JniRuntime.JavaObject] AccessController::do_privileged_with_combiner_privileged_exception_action(
  action : PrivilegedExceptionAction[T],
) -> T? raise @JniRuntime.JniError {
  let value = m_access_controller__do_privileged_with_combiner_privileged_exception_action.invoke_static_obj_obj(
    action.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessController::cast(
  obj : T,
) -> AccessController? {
  @JniRuntime.cast(obj.as_jobject())
}

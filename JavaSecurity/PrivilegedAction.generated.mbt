///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/security/PrivilegedAction>
/// java: java.security.PrivilegedAction
pub struct PrivilegedAction[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for PrivilegedAction[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for PrivilegedAction[T] with fn from_jobject(
  obj,
) {
  PrivilegedAction(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for PrivilegedAction[T] with fn static_class_name() {
  Some(b"java/security/PrivilegedAction")
}

///|
pub impl[T] Eq for PrivilegedAction[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for PrivilegedAction[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for PrivilegedAction[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrivilegedAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrivilegedAction with Eq::{equal, not_equal}

///|
pub extend PrivilegedAction with Hash::{hash_combine, hash}

///|
pub extend PrivilegedAction with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for PrivilegedAction[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrivilegedAction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrivilegedAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrivilegedAction {
  fn as_privileged_action(Self) -> PrivilegedAction[@JniRuntime.JObject]
}

///|
pub impl[T] IsPrivilegedAction for PrivilegedAction[T] with fn as_privileged_action(
  self,
) {
  PrivilegedAction::from_jobject(self.0)
}

///|
pub extend PrivilegedAction with IsPrivilegedAction::{as_privileged_action}

///|
pub fn[T] PrivilegedAction::as_object(
  self : PrivilegedAction[T],
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_privileged_action__run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PrivilegedAction", b"run", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/java/security/PrivilegedAction#run()>
pub fn[T : @JniRuntime.JavaObject] PrivilegedAction::run(
  self : PrivilegedAction[T],
) -> T? {
  let value = m_privileged_action__run.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] PrivilegedAction::cast(
  obj : W,
) -> PrivilegedAction[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.security.PrivilegedAction.run`.
pub fn[T : @JniRuntime.JavaObject] PrivilegedAction::implement(
  run : () -> T? raise?,
) -> PrivilegedAction[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/security/PrivilegedAction"], (
    __sig,
    _args,
  ) => {
    if __sig == "run()Ljava/lang/Object;" {
      match run() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  PrivilegedAction::from_jobject(__proxy)
}

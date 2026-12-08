///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/security/PrivilegedExceptionAction>
/// java: java.security.PrivilegedExceptionAction
pub struct PrivilegedExceptionAction[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for PrivilegedExceptionAction[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for PrivilegedExceptionAction[T] with fn from_jobject(
  obj,
) {
  PrivilegedExceptionAction(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for PrivilegedExceptionAction[T] with fn static_class_name() {
  Some(b"java/security/PrivilegedExceptionAction")
}

///|
pub impl[T] Eq for PrivilegedExceptionAction[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for PrivilegedExceptionAction[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for PrivilegedExceptionAction[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrivilegedExceptionAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrivilegedExceptionAction with Eq::{equal, not_equal}

///|
pub extend PrivilegedExceptionAction with Hash::{hash_combine, hash}

///|
pub extend PrivilegedExceptionAction with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for PrivilegedExceptionAction[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrivilegedExceptionAction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrivilegedExceptionAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrivilegedExceptionAction {
  fn as_privileged_exception_action(Self) -> PrivilegedExceptionAction[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsPrivilegedExceptionAction for PrivilegedExceptionAction[T] with fn as_privileged_exception_action(
  self,
) {
  PrivilegedExceptionAction::from_jobject(self.0)
}

///|
pub extend PrivilegedExceptionAction with IsPrivilegedExceptionAction::{
  as_privileged_exception_action,
}

///|
pub fn[T] PrivilegedExceptionAction::as_object(
  self : PrivilegedExceptionAction[T],
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_privileged_exception_action__run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PrivilegedExceptionAction", b"run", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/java/security/PrivilegedExceptionAction#run()>
pub fn[T : @JniRuntime.JavaObject] PrivilegedExceptionAction::run(
  self : PrivilegedExceptionAction[T],
) -> T? raise @JniRuntime.JniError {
  let value = m_privileged_exception_action__run.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] PrivilegedExceptionAction::cast(
  obj : W,
) -> PrivilegedExceptionAction[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.security.PrivilegedExceptionAction.run`.
pub fn[T : @JniRuntime.JavaObject] PrivilegedExceptionAction::implement(
  run : () -> T? raise?,
) -> PrivilegedExceptionAction[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"java/security/PrivilegedExceptionAction"],
    (__sig, _args) => {
      if __sig == "run()Ljava/lang/Object;" {
        match run() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  PrivilegedExceptionAction::from_jobject(__proxy)
}

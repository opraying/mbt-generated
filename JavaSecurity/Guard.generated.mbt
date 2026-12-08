///|
/// Docs: <https://developer.android.com/reference/java/security/Guard>
/// java: java.security.Guard
pub struct Guard(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Guard with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Guard with fn from_jobject(obj) {
  Guard(obj)
}

///|
pub impl @JniRuntime.JavaObject for Guard with fn static_class_name() {
  Some(b"java/security/Guard")
}

///|
pub impl Eq for Guard with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Guard with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Guard with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Guard with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Guard with Eq::{equal, not_equal}

///|
pub extend Guard with Hash::{hash_combine, hash}

///|
pub extend Guard with Show::{output, to_string}

///|
pub impl @debug.Debug for Guard with fn to_repr(self) {
  @debug.Repr::opaque_("Guard", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Guard with @debug.Debug::{to_repr}

///|
pub(open) trait IsGuard {
  fn as_guard(Self) -> Guard
}

///|
pub impl IsGuard for Guard with fn as_guard(self) {
  self
}

///|
pub extend Guard with IsGuard::{as_guard}

///|
pub fn Guard::as_object(self : Guard) -> @JniRuntime.JObject {
  self.0
}

///|
let m_guard__check_guard : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Guard", b"checkGuard", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Guard#checkGuard(java.lang.Object)>
pub fn Guard::check_guard(self : Guard, arg0 : @JniRuntime.JObject) -> Unit {
  m_guard__check_guard.invoke_void_obj(self.0, arg0.as_jobject())
}

///|
pub fn[T : @JniRuntime.JavaObject] Guard::cast(obj : T) -> Guard? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.security.Guard.checkGuard`.
pub fn Guard::implement(
  check_guard : (@JniRuntime.JObject?) -> Unit raise?,
) -> Guard raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/security/Guard"], (
    __sig,
    __args,
  ) => {
    if __sig == "checkGuard(Ljava/lang/Object;)V" && __args.length() >= 1 {
      let __a0 : @JniRuntime.JObject? = match __args[0] {
        None => None
        Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
      }
      check_guard(__a0)
      None
    } else {
      None
    }
  })
  Guard::from_jobject(__proxy)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/GuardedObject>
/// java: java.security.GuardedObject
pub struct GuardedObject(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GuardedObject with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GuardedObject with fn from_jobject(obj) {
  GuardedObject(obj)
}

///|
pub impl @JniRuntime.JavaObject for GuardedObject with fn static_class_name() {
  Some(b"java/security/GuardedObject")
}

///|
pub impl Eq for GuardedObject with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GuardedObject with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GuardedObject with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GuardedObject with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GuardedObject with Eq::{equal, not_equal}

///|
pub extend GuardedObject with Hash::{hash_combine, hash}

///|
pub extend GuardedObject with Show::{output, to_string}

///|
pub impl @debug.Debug for GuardedObject with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GuardedObject",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GuardedObject with @debug.Debug::{to_repr}

///|
pub(open) trait IsGuardedObject {
  fn as_guarded_object(Self) -> GuardedObject
}

///|
pub impl IsGuardedObject for GuardedObject with fn as_guarded_object(self) {
  self
}

///|
pub extend GuardedObject with IsGuardedObject::{as_guarded_object}

///|
pub fn GuardedObject::as_serializable(
  self : GuardedObject,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn GuardedObject::as_object(self : GuardedObject) -> @JniRuntime.JObject {
  self.0
}

///|
let m_guarded_object__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/GuardedObject", b"<init>", b"(Ljava/lang/Object;Ljava/security/Guard;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/GuardedObject#GuardedObject(java.lang.Object,%20java.security.Guard)>
pub fn[T : IsGuard] GuardedObject::new(
  object : @JniRuntime.JObject,
  guard_ : T,
) -> GuardedObject {
  let args = m_guarded_object__new.borrow_args(2)
  let held0 = object.as_jobject()
  args.set_obj(0, held0)
  let held1 = guard_.as_guard().as_jobject()
  args.set_obj(1, held1)
  let made = m_guarded_object__new.invoke_new(args)
  m_guarded_object__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GuardedObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GuardedObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_guarded_object__object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/GuardedObject", b"getObject", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/GuardedObject#getObject()>
pub fn GuardedObject::object(self : GuardedObject) -> @JniRuntime.JObject? {
  let value = m_guarded_object__object.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] GuardedObject::cast(
  obj : T,
) -> GuardedObject? {
  @JniRuntime.cast(obj.as_jobject())
}

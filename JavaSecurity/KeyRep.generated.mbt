///|
/// Docs: <https://developer.android.com/reference/java/security/KeyRep>
/// java: java.security.KeyRep
pub struct KeyRep(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyRep with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyRep with fn from_jobject(obj) {
  KeyRep(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyRep with fn static_class_name() {
  Some(b"java/security/KeyRep")
}

///|
pub impl Eq for KeyRep with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyRep with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyRep with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyRep with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyRep with Eq::{equal, not_equal}

///|
pub extend KeyRep with Hash::{hash_combine, hash}

///|
pub extend KeyRep with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyRep with fn to_repr(self) {
  @debug.Repr::opaque_("KeyRep", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyRep with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyRep {
  fn as_key_rep(Self) -> KeyRep
}

///|
pub impl IsKeyRep for KeyRep with fn as_key_rep(self) {
  self
}

///|
pub extend KeyRep with IsKeyRep::{as_key_rep}

///|
pub fn KeyRep::as_serializable(self : KeyRep) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyRep::as_object(self : KeyRep) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_rep__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyRep", b"<init>", b"(Ljava/security/KeyRep$Type;Ljava/lang/String;Ljava/lang/String;[B)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyRep#KeyRep(java.security.KeyRep.Type,%20java.lang.String,%20java.lang.String,%20byte[])>
pub fn[T : IsKeyRep_Type] KeyRep::new(
  type_ : T,
  algorithm : String,
  format : String,
  encoded : @JniRuntime.JByteArray,
) -> KeyRep {
  let args = m_key_rep__new.borrow_args(4)
  let held0 = type_.as_key_rep_type().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, algorithm)
  args.set_string(2, format)
  let held3 = encoded.as_jobject()
  args.set_obj(3, held3)
  let made = m_key_rep__new.invoke_new(args)
  args.drop_locals()
  m_key_rep__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => KeyRep::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyRep::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_rep__read_resolve : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyRep", b"readResolve", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyRep#readResolve()>
pub fn KeyRep::read_resolve(
  self : KeyRep,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let value = m_key_rep__read_resolve.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyRep::cast(obj : T) -> KeyRep? {
  @JniRuntime.cast(obj.as_jobject())
}

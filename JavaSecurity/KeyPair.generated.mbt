///|
/// Docs: <https://developer.android.com/reference/java/security/KeyPair>
/// java: java.security.KeyPair
pub struct KeyPair(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyPair with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyPair with fn from_jobject(obj) {
  KeyPair(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyPair with fn static_class_name() {
  Some(b"java/security/KeyPair")
}

///|
pub impl Eq for KeyPair with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyPair with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyPair with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyPair with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyPair with Eq::{equal, not_equal}

///|
pub extend KeyPair with Hash::{hash_combine, hash}

///|
pub extend KeyPair with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyPair with fn to_repr(self) {
  @debug.Repr::opaque_("KeyPair", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyPair with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyPair {
  fn as_key_pair(Self) -> KeyPair
}

///|
pub impl IsKeyPair for KeyPair with fn as_key_pair(self) {
  self
}

///|
pub extend KeyPair with IsKeyPair::{as_key_pair}

///|
pub fn KeyPair::as_serializable(self : KeyPair) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyPair::as_object(self : KeyPair) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_pair__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyPair", b"<init>", b"(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyPair#KeyPair(java.security.PublicKey,%20java.security.PrivateKey)>
pub fn[T0 : IsPublicKey, T1 : IsPrivateKey] KeyPair::new(
  public_key : T0,
  private_key : T1,
) -> KeyPair {
  let args = m_key_pair__new.borrow_args(2)
  let held0 = public_key.as_public_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = private_key.as_private_key().as_jobject()
  args.set_obj(1, held1)
  let made = m_key_pair__new.invoke_new(args)
  m_key_pair__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyPair::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyPair::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_pair__private : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyPair", b"getPrivate", b"()Ljava/security/PrivateKey;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyPair#getPrivate()>
pub fn KeyPair::private(self : KeyPair) -> PrivateKey? {
  let value = m_key_pair__private.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PrivateKey::from_jobject(obj))
  }
}

///|
let m_key_pair__public : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyPair", b"getPublic", b"()Ljava/security/PublicKey;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyPair#getPublic()>
pub fn KeyPair::public(self : KeyPair) -> PublicKey? {
  let value = m_key_pair__public.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PublicKey::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyPair::cast(obj : T) -> KeyPair? {
  @JniRuntime.cast(obj.as_jobject())
}

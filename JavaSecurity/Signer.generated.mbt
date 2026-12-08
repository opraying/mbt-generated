///|
/// Docs: <https://developer.android.com/reference/java/security/Signer>
/// java: java.security.Signer
pub struct Signer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Signer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Signer with fn from_jobject(obj) {
  Signer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Signer with fn static_class_name() {
  Some(b"java/security/Signer")
}

///|
pub impl Eq for Signer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Signer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Signer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Signer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Signer with Eq::{equal, not_equal}

///|
pub extend Signer with Hash::{hash_combine, hash}

///|
pub extend Signer with Show::{output, to_string}

///|
pub impl @debug.Debug for Signer with fn to_repr(self) {
  @debug.Repr::opaque_("Signer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Signer with @debug.Debug::{to_repr}

///|
pub(open) trait IsSigner {
  fn as_signer(Self) -> Signer
}

///|
pub impl IsSigner for Signer with fn as_signer(self) {
  self
}

///|
pub extend Signer with IsSigner::{as_signer}

///|
pub fn Signer::as_serializable(self : Signer) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn Signer::as_object(self : Signer) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsIdentity for Signer with fn as_identity(self) {
  Identity::from_jobject(self.0)
}

///|
pub extend Signer with IsIdentity::{as_identity}

///|
pub impl IsPrincipal for Signer with fn as_principal(self) {
  Principal::from_jobject(self.0)
}

///|
pub extend Signer with IsPrincipal::{as_principal}

///|
let m_signer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signer", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signer#Signer()>
pub fn Signer::new() -> Signer {
  let made = m_signer__new.invoke_new_0()
  match made {
    Some(obj) => Signer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Signer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_signer__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signer", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signer#Signer(java.lang.String)>
pub fn Signer::new_string(name : String) -> Signer {
  let args = m_signer__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_signer__new_string.invoke_new(args)
  args.drop_locals()
  m_signer__new_string.release_args()
  match made {
    Some(obj) => Signer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Signer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_signer__new_string_identity_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signer", b"<init>", b"(Ljava/lang/String;Ljava/security/IdentityScope;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signer#Signer(java.lang.String,%20java.security.IdentityScope)>
pub fn[T : IsIdentityScope] Signer::new_string_identity_scope(
  name : String,
  scope : T,
) -> Signer raise @JniRuntime.JniError {
  let args = m_signer__new_string_identity_scope.borrow_args(2)
  args.set_string(0, name)
  let held1 = scope.as_identity_scope().as_jobject()
  args.set_obj(1, held1)
  let made = m_signer__new_string_identity_scope.invoke_new(args)
  args.drop_locals()
  m_signer__new_string_identity_scope.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Signer::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_signer__private_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signer", b"getPrivateKey", b"()Ljava/security/PrivateKey;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signer#getPrivateKey()>
pub fn Signer::private_key(self : Signer) -> PrivateKey? {
  let value = m_signer__private_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PrivateKey::from_jobject(obj))
  }
}

///|
let m_signer__set_key_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signer", b"setKeyPair", b"(Ljava/security/KeyPair;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signer#setKeyPair(java.security.KeyPair)>
pub fn[T : IsKeyPair] Signer::set_key_pair(
  self : Signer,
  pair : T,
) -> Unit raise @JniRuntime.JniError {
  m_signer__set_key_pair.invoke_void_obj(
    self.0,
    pair.as_key_pair().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_signer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signer#toString()>
pub fn Signer::to_string_(self : Signer) -> String? {
  let value = m_signer__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Signer::cast(obj : T) -> Signer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getName()>
pub fn Signer::name(self : Signer) -> String? {
  self.as_identity().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getScope()>
pub fn Signer::scope(self : Signer) -> IdentityScope? {
  self.as_identity().scope()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getPublicKey()>
pub fn Signer::public_key(self : Signer) -> PublicKey? {
  self.as_identity().public_key()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#setPublicKey(java.security.PublicKey)>
pub fn[T : IsPublicKey] Signer::set_public_key(
  self : Signer,
  key : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_identity().set_public_key(key)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#setInfo(java.lang.String)>
pub fn Signer::set_info(self : Signer, info : String) -> Unit {
  self.as_identity().set_info(info)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getInfo()>
pub fn Signer::info(self : Signer) -> String? {
  self.as_identity().info()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#addCertificate(java.security.Certificate)>
pub fn[T : IsCertificate] Signer::add_certificate(
  self : Signer,
  certificate : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_identity().add_certificate(certificate)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#removeCertificate(java.security.Certificate)>
pub fn[T : IsCertificate] Signer::remove_certificate(
  self : Signer,
  certificate : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_identity().remove_certificate(certificate)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#certificates()>
pub fn Signer::certificates(
  self : Signer,
) -> @JniRuntime.JObjectArray[Certificate]? {
  self.as_identity().certificates()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#equals(java.lang.Object)>
pub fn Signer::equals(self : Signer, identity : @JniRuntime.JObject) -> Bool {
  self.as_identity().equals(identity)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#identityEquals(java.security.Identity)>
pub fn[T : IsIdentity] Signer::identity_equals(
  self : Signer,
  identity : T,
) -> Bool {
  self.as_identity().identity_equals(identity)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#toString(boolean)>
pub fn Signer::to_string_bool(self : Signer, detailed : Bool) -> String? {
  self.as_identity().to_string_bool(detailed)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#hashCode()>
pub fn Signer::hash_code(self : Signer) -> Int32 {
  self.as_identity().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Principal#implies(javax.security.auth.Subject)>
pub fn[T : @JavaxSecurityAuth.IsSubject] Signer::implies(
  self : Signer,
  subject : T,
) -> Bool {
  self.as_principal().implies(subject)
}

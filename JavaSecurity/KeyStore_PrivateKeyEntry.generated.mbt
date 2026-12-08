///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PrivateKeyEntry>
/// java: java.security.KeyStore$PrivateKeyEntry
pub struct KeyStore_PrivateKeyEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore_PrivateKeyEntry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_PrivateKeyEntry with fn from_jobject(
  obj,
) {
  KeyStore_PrivateKeyEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_PrivateKeyEntry with fn static_class_name() {
  Some(b"java/security/KeyStore$PrivateKeyEntry")
}

///|
pub impl Eq for KeyStore_PrivateKeyEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore_PrivateKeyEntry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore_PrivateKeyEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore_PrivateKeyEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore_PrivateKeyEntry with Eq::{equal, not_equal}

///|
pub extend KeyStore_PrivateKeyEntry with Hash::{hash_combine, hash}

///|
pub extend KeyStore_PrivateKeyEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore_PrivateKeyEntry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStore_PrivateKeyEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStore_PrivateKeyEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore_PrivateKeyEntry {
  fn as_key_store_private_key_entry(Self) -> KeyStore_PrivateKeyEntry
}

///|
pub impl IsKeyStore_PrivateKeyEntry for KeyStore_PrivateKeyEntry with fn as_key_store_private_key_entry(
  self,
) {
  self
}

///|
pub extend KeyStore_PrivateKeyEntry with IsKeyStore_PrivateKeyEntry::{
  as_key_store_private_key_entry,
}

///|
pub fn KeyStore_PrivateKeyEntry::as_object(
  self : KeyStore_PrivateKeyEntry,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsKeyStore_Entry for KeyStore_PrivateKeyEntry with fn as_key_store_entry(
  self,
) {
  KeyStore_Entry::from_jobject(self.0)
}

///|
pub extend KeyStore_PrivateKeyEntry with IsKeyStore_Entry::{as_key_store_entry}

///|
let m_key_store_private_key_entry__attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PrivateKeyEntry", b"getAttributes", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/security/KeyStore$Entry$Attribute;>;
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PrivateKeyEntry#getAttributes()>
pub fn KeyStore_PrivateKeyEntry::attributes(
  self : KeyStore_PrivateKeyEntry,
) -> @JniRuntime.JObject? {
  let value = m_key_store_private_key_entry__attributes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_key_store_private_key_entry__certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PrivateKeyEntry", b"getCertificate", b"()Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PrivateKeyEntry#getCertificate()>
pub fn KeyStore_PrivateKeyEntry::certificate(
  self : KeyStore_PrivateKeyEntry,
) -> @JavaSecurityCert.Certificate? {
  let value = m_key_store_private_key_entry__certificate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurityCert.Certificate::from_jobject(obj))
  }
}

///|
let m_key_store_private_key_entry__certificate_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PrivateKeyEntry", b"getCertificateChain", b"()[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PrivateKeyEntry#getCertificateChain()>
pub fn KeyStore_PrivateKeyEntry::certificate_chain(
  self : KeyStore_PrivateKeyEntry,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? {
  let value = m_key_store_private_key_entry__certificate_chain.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_key_store_private_key_entry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PrivateKeyEntry", b"<init>", b"(Ljava/security/PrivateKey;[Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PrivateKeyEntry#PrivateKeyEntry(java.security.PrivateKey,%20java.security.cert.Certificate[])>
pub fn[T : IsPrivateKey] KeyStore_PrivateKeyEntry::new(
  private_key : T,
  chain : @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate],
) -> KeyStore_PrivateKeyEntry {
  let args = m_key_store_private_key_entry__new.borrow_args(2)
  let held0 = private_key.as_private_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = chain.as_jobject()
  args.set_obj(1, held1)
  let made = m_key_store_private_key_entry__new.invoke_new(args)
  m_key_store_private_key_entry__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyStore_PrivateKeyEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore_PrivateKeyEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_private_key_entry__new_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PrivateKeyEntry", b"<init>", b"(Ljava/security/PrivateKey;[Ljava/security/cert/Certificate;Ljava/util/Set;)V",
  false,
)

///|
/// signature: (Ljava/security/PrivateKey;[Ljava/security/cert/Certificate;Ljava/util/Set<Ljava/security/KeyStore$Entry$Attribute;>;)V
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PrivateKeyEntry#PrivateKeyEntry(java.security.PrivateKey,%20java.security.cert.Certificate[],%20java.util.Set)>
pub fn[T : IsPrivateKey] KeyStore_PrivateKeyEntry::new_set(
  private_key : T,
  chain : @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate],
  attributes : @JniRuntime.JObject,
) -> KeyStore_PrivateKeyEntry {
  let args = m_key_store_private_key_entry__new_set.borrow_args(3)
  let held0 = private_key.as_private_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = chain.as_jobject()
  args.set_obj(1, held1)
  let held2 = attributes.as_jobject()
  args.set_obj(2, held2)
  let made = m_key_store_private_key_entry__new_set.invoke_new(args)
  m_key_store_private_key_entry__new_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => KeyStore_PrivateKeyEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore_PrivateKeyEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_private_key_entry__private_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PrivateKeyEntry", b"getPrivateKey", b"()Ljava/security/PrivateKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PrivateKeyEntry#getPrivateKey()>
pub fn KeyStore_PrivateKeyEntry::private_key(
  self : KeyStore_PrivateKeyEntry,
) -> PrivateKey? {
  let value = m_key_store_private_key_entry__private_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PrivateKey::from_jobject(obj))
  }
}

///|
let m_key_store_private_key_entry__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PrivateKeyEntry", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PrivateKeyEntry#toString()>
pub fn KeyStore_PrivateKeyEntry::to_string_(
  self : KeyStore_PrivateKeyEntry,
) -> String? {
  let value = m_key_store_private_key_entry__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore_PrivateKeyEntry::cast(
  obj : T,
) -> KeyStore_PrivateKeyEntry? {
  @JniRuntime.cast(obj.as_jobject())
}

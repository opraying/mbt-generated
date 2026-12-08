///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.TrustedCertificateEntry>
/// java: java.security.KeyStore$TrustedCertificateEntry
pub struct KeyStore_TrustedCertificateEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore_TrustedCertificateEntry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_TrustedCertificateEntry with fn from_jobject(
  obj,
) {
  KeyStore_TrustedCertificateEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_TrustedCertificateEntry with fn static_class_name() {
  Some(b"java/security/KeyStore$TrustedCertificateEntry")
}

///|
pub impl Eq for KeyStore_TrustedCertificateEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore_TrustedCertificateEntry with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore_TrustedCertificateEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore_TrustedCertificateEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore_TrustedCertificateEntry with Eq::{equal, not_equal}

///|
pub extend KeyStore_TrustedCertificateEntry with Hash::{hash_combine, hash}

///|
pub extend KeyStore_TrustedCertificateEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore_TrustedCertificateEntry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStore_TrustedCertificateEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStore_TrustedCertificateEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore_TrustedCertificateEntry {
  fn as_key_store_trusted_certificate_entry(Self) -> KeyStore_TrustedCertificateEntry
}

///|
pub impl IsKeyStore_TrustedCertificateEntry for KeyStore_TrustedCertificateEntry with fn as_key_store_trusted_certificate_entry(
  self,
) {
  self
}

///|
pub extend KeyStore_TrustedCertificateEntry with IsKeyStore_TrustedCertificateEntry::{
  as_key_store_trusted_certificate_entry,
}

///|
pub fn KeyStore_TrustedCertificateEntry::as_object(
  self : KeyStore_TrustedCertificateEntry,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsKeyStore_Entry for KeyStore_TrustedCertificateEntry with fn as_key_store_entry(
  self,
) {
  KeyStore_Entry::from_jobject(self.0)
}

///|
pub extend KeyStore_TrustedCertificateEntry with IsKeyStore_Entry::{
  as_key_store_entry,
}

///|
let m_key_store_trusted_certificate_entry__attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$TrustedCertificateEntry", b"getAttributes", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/security/KeyStore$Entry$Attribute;>;
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.TrustedCertificateEntry#getAttributes()>
pub fn KeyStore_TrustedCertificateEntry::attributes(
  self : KeyStore_TrustedCertificateEntry,
) -> @JniRuntime.JObject? {
  let value = m_key_store_trusted_certificate_entry__attributes.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_key_store_trusted_certificate_entry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$TrustedCertificateEntry", b"<init>", b"(Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.TrustedCertificateEntry#TrustedCertificateEntry(java.security.cert.Certificate)>
pub fn[T : @JavaSecurityCert.IsCertificate] KeyStore_TrustedCertificateEntry::new(
  trusted_cert : T,
) -> KeyStore_TrustedCertificateEntry {
  let made = m_key_store_trusted_certificate_entry__new.invoke_new_obj(
    trusted_cert.as_certificate().as_jobject(),
  )
  match made {
    Some(obj) => KeyStore_TrustedCertificateEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore_TrustedCertificateEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_trusted_certificate_entry__new_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$TrustedCertificateEntry", b"<init>", b"(Ljava/security/cert/Certificate;Ljava/util/Set;)V",
  false,
)

///|
/// signature: (Ljava/security/cert/Certificate;Ljava/util/Set<Ljava/security/KeyStore$Entry$Attribute;>;)V
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.TrustedCertificateEntry#TrustedCertificateEntry(java.security.cert.Certificate,%20java.util.Set)>
pub fn[T : @JavaSecurityCert.IsCertificate] KeyStore_TrustedCertificateEntry::new_set(
  trusted_cert : T,
  attributes : @JniRuntime.JObject,
) -> KeyStore_TrustedCertificateEntry {
  let args = m_key_store_trusted_certificate_entry__new_set.borrow_args(2)
  let held0 = trusted_cert.as_certificate().as_jobject()
  args.set_obj(0, held0)
  let held1 = attributes.as_jobject()
  args.set_obj(1, held1)
  let made = m_key_store_trusted_certificate_entry__new_set.invoke_new(args)
  m_key_store_trusted_certificate_entry__new_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyStore_TrustedCertificateEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore_TrustedCertificateEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_trusted_certificate_entry__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$TrustedCertificateEntry", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.TrustedCertificateEntry#toString()>
pub fn KeyStore_TrustedCertificateEntry::to_string_(
  self : KeyStore_TrustedCertificateEntry,
) -> String? {
  let value = m_key_store_trusted_certificate_entry__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_key_store_trusted_certificate_entry__trusted_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$TrustedCertificateEntry", b"getTrustedCertificate", b"()Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.TrustedCertificateEntry#getTrustedCertificate()>
pub fn KeyStore_TrustedCertificateEntry::trusted_certificate(
  self : KeyStore_TrustedCertificateEntry,
) -> @JavaSecurityCert.Certificate? {
  let value = m_key_store_trusted_certificate_entry__trusted_certificate.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaSecurityCert.Certificate::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore_TrustedCertificateEntry::cast(
  obj : T,
) -> KeyStore_TrustedCertificateEntry? {
  @JniRuntime.cast(obj.as_jobject())
}

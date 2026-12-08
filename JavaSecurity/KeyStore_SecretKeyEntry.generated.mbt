///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.SecretKeyEntry>
/// java: java.security.KeyStore$SecretKeyEntry
pub struct KeyStore_SecretKeyEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore_SecretKeyEntry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_SecretKeyEntry with fn from_jobject(
  obj,
) {
  KeyStore_SecretKeyEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_SecretKeyEntry with fn static_class_name() {
  Some(b"java/security/KeyStore$SecretKeyEntry")
}

///|
pub impl Eq for KeyStore_SecretKeyEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore_SecretKeyEntry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore_SecretKeyEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore_SecretKeyEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore_SecretKeyEntry with Eq::{equal, not_equal}

///|
pub extend KeyStore_SecretKeyEntry with Hash::{hash_combine, hash}

///|
pub extend KeyStore_SecretKeyEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore_SecretKeyEntry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStore_SecretKeyEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStore_SecretKeyEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore_SecretKeyEntry {
  fn as_key_store_secret_key_entry(Self) -> KeyStore_SecretKeyEntry
}

///|
pub impl IsKeyStore_SecretKeyEntry for KeyStore_SecretKeyEntry with fn as_key_store_secret_key_entry(
  self,
) {
  self
}

///|
pub extend KeyStore_SecretKeyEntry with IsKeyStore_SecretKeyEntry::{
  as_key_store_secret_key_entry,
}

///|
pub fn KeyStore_SecretKeyEntry::as_object(
  self : KeyStore_SecretKeyEntry,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsKeyStore_Entry for KeyStore_SecretKeyEntry with fn as_key_store_entry(
  self,
) {
  KeyStore_Entry::from_jobject(self.0)
}

///|
pub extend KeyStore_SecretKeyEntry with IsKeyStore_Entry::{as_key_store_entry}

///|
let m_key_store_secret_key_entry__attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$SecretKeyEntry", b"getAttributes", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/security/KeyStore$Entry$Attribute;>;
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.SecretKeyEntry#getAttributes()>
pub fn KeyStore_SecretKeyEntry::attributes(
  self : KeyStore_SecretKeyEntry,
) -> @JniRuntime.JObject? {
  let value = m_key_store_secret_key_entry__attributes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_key_store_secret_key_entry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$SecretKeyEntry", b"<init>", b"(Ljavax/crypto/SecretKey;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.SecretKeyEntry#SecretKeyEntry(javax.crypto.SecretKey)>
pub fn KeyStore_SecretKeyEntry::new(
  secret_key : @JniRuntime.JObject,
) -> KeyStore_SecretKeyEntry {
  let made = m_key_store_secret_key_entry__new.invoke_new_obj(
    secret_key.as_jobject(),
  )
  match made {
    Some(obj) => KeyStore_SecretKeyEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore_SecretKeyEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_secret_key_entry__new_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$SecretKeyEntry", b"<init>", b"(Ljavax/crypto/SecretKey;Ljava/util/Set;)V",
  false,
)

///|
/// signature: (Ljavax/crypto/SecretKey;Ljava/util/Set<Ljava/security/KeyStore$Entry$Attribute;>;)V
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.SecretKeyEntry#SecretKeyEntry(javax.crypto.SecretKey,%20java.util.Set)>
pub fn KeyStore_SecretKeyEntry::new_set(
  secret_key : @JniRuntime.JObject,
  attributes : @JniRuntime.JObject,
) -> KeyStore_SecretKeyEntry {
  let args = m_key_store_secret_key_entry__new_set.borrow_args(2)
  let held0 = secret_key.as_jobject()
  args.set_obj(0, held0)
  let held1 = attributes.as_jobject()
  args.set_obj(1, held1)
  let made = m_key_store_secret_key_entry__new_set.invoke_new(args)
  m_key_store_secret_key_entry__new_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyStore_SecretKeyEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore_SecretKeyEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_secret_key_entry__secret_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$SecretKeyEntry", b"getSecretKey", b"()Ljavax/crypto/SecretKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.SecretKeyEntry#getSecretKey()>
pub fn KeyStore_SecretKeyEntry::secret_key(
  self : KeyStore_SecretKeyEntry,
) -> @JniRuntime.JObject? {
  let value = m_key_store_secret_key_entry__secret_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_key_store_secret_key_entry__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$SecretKeyEntry", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.SecretKeyEntry#toString()>
pub fn KeyStore_SecretKeyEntry::to_string_(
  self : KeyStore_SecretKeyEntry,
) -> String? {
  let value = m_key_store_secret_key_entry__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore_SecretKeyEntry::cast(
  obj : T,
) -> KeyStore_SecretKeyEntry? {
  @JniRuntime.cast(obj.as_jobject())
}

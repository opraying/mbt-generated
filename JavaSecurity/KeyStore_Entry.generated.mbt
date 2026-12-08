///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Entry>
/// java: java.security.KeyStore$Entry
pub struct KeyStore_Entry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore_Entry with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_Entry with fn from_jobject(obj) {
  KeyStore_Entry(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_Entry with fn static_class_name() {
  Some(b"java/security/KeyStore$Entry")
}

///|
pub impl Eq for KeyStore_Entry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore_Entry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore_Entry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore_Entry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore_Entry with Eq::{equal, not_equal}

///|
pub extend KeyStore_Entry with Hash::{hash_combine, hash}

///|
pub extend KeyStore_Entry with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore_Entry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStore_Entry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStore_Entry with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore_Entry {
  fn as_key_store_entry(Self) -> KeyStore_Entry
}

///|
pub impl IsKeyStore_Entry for KeyStore_Entry with fn as_key_store_entry(self) {
  self
}

///|
pub extend KeyStore_Entry with IsKeyStore_Entry::{as_key_store_entry}

///|
pub fn KeyStore_Entry::as_object(self : KeyStore_Entry) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_store_entry__attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$Entry", b"getAttributes", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/security/KeyStore$Entry$Attribute;>;
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Entry#getAttributes()>
pub fn KeyStore_Entry::attributes(
  self : KeyStore_Entry,
) -> @JniRuntime.JObject? {
  let value = m_key_store_entry__attributes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore_Entry::cast(
  obj : T,
) -> KeyStore_Entry? {
  @JniRuntime.cast(obj.as_jobject())
}

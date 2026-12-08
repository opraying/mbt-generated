///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Entry.Attribute>
/// java: java.security.KeyStore$Entry$Attribute
pub struct KeyStore_Entry_Attribute(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore_Entry_Attribute with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_Entry_Attribute with fn from_jobject(
  obj,
) {
  KeyStore_Entry_Attribute(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_Entry_Attribute with fn static_class_name() {
  Some(b"java/security/KeyStore$Entry$Attribute")
}

///|
pub impl Eq for KeyStore_Entry_Attribute with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore_Entry_Attribute with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore_Entry_Attribute with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore_Entry_Attribute with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore_Entry_Attribute with Eq::{equal, not_equal}

///|
pub extend KeyStore_Entry_Attribute with Hash::{hash_combine, hash}

///|
pub extend KeyStore_Entry_Attribute with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore_Entry_Attribute with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStore_Entry_Attribute",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStore_Entry_Attribute with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore_Entry_Attribute {
  fn as_key_store_entry_attribute(Self) -> KeyStore_Entry_Attribute
}

///|
pub impl IsKeyStore_Entry_Attribute for KeyStore_Entry_Attribute with fn as_key_store_entry_attribute(
  self,
) {
  self
}

///|
pub extend KeyStore_Entry_Attribute with IsKeyStore_Entry_Attribute::{
  as_key_store_entry_attribute,
}

///|
pub fn KeyStore_Entry_Attribute::as_object(
  self : KeyStore_Entry_Attribute,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_store_entry_attribute__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$Entry$Attribute", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Entry.Attribute#getName()>
pub fn KeyStore_Entry_Attribute::name(
  self : KeyStore_Entry_Attribute,
) -> String? {
  let value = m_key_store_entry_attribute__name.invoke_string_0(self.0)
  value
}

///|
let m_key_store_entry_attribute__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$Entry$Attribute", b"getValue", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.Entry.Attribute#getValue()>
pub fn KeyStore_Entry_Attribute::value(
  self : KeyStore_Entry_Attribute,
) -> String? {
  let value = m_key_store_entry_attribute__value.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore_Entry_Attribute::cast(
  obj : T,
) -> KeyStore_Entry_Attribute? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.security.KeyStore$Entry$Attribute`.
pub fn KeyStore_Entry_Attribute::implement(
  name? : () -> String? raise?,
  value? : () -> String? raise?,
) -> KeyStore_Entry_Attribute raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"java/security/KeyStore$Entry$Attribute"],
    (__sig, _args) => {
      if __sig == "getName()Ljava/lang/String;" {
        match name {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__s) => @JniRuntime.jstring(__s)
            }
        }
      } else if __sig == "getValue()Ljava/lang/String;" {
        match value {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__s) => @JniRuntime.jstring(__s)
            }
        }
      } else {
        None
      }
    },
  )
  KeyStore_Entry_Attribute::from_jobject(__proxy)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/PKCS12Attribute>
/// java: java.security.PKCS12Attribute
pub struct PKCS12Attribute(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PKCS12Attribute with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PKCS12Attribute with fn from_jobject(obj) {
  PKCS12Attribute(obj)
}

///|
pub impl @JniRuntime.JavaObject for PKCS12Attribute with fn static_class_name() {
  Some(b"java/security/PKCS12Attribute")
}

///|
pub impl Eq for PKCS12Attribute with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PKCS12Attribute with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PKCS12Attribute with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PKCS12Attribute with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PKCS12Attribute with Eq::{equal, not_equal}

///|
pub extend PKCS12Attribute with Hash::{hash_combine, hash}

///|
pub extend PKCS12Attribute with Show::{output, to_string}

///|
pub impl @debug.Debug for PKCS12Attribute with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PKCS12Attribute",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PKCS12Attribute with @debug.Debug::{to_repr}

///|
pub(open) trait IsPKCS12Attribute {
  fn as_pkcs12attribute(Self) -> PKCS12Attribute
}

///|
pub impl IsPKCS12Attribute for PKCS12Attribute with fn as_pkcs12attribute(self) {
  self
}

///|
pub extend PKCS12Attribute with IsPKCS12Attribute::{as_pkcs12attribute}

///|
pub fn PKCS12Attribute::as_object(
  self : PKCS12Attribute,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsKeyStore_Entry_Attribute for PKCS12Attribute with fn as_key_store_entry_attribute(
  self,
) {
  KeyStore_Entry_Attribute::from_jobject(self.0)
}

///|
pub extend PKCS12Attribute with IsKeyStore_Entry_Attribute::{
  as_key_store_entry_attribute,
}

///|
let m_pkcs12attribute__encoded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PKCS12Attribute", b"getEncoded", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PKCS12Attribute#getEncoded()>
pub fn PKCS12Attribute::encoded(
  self : PKCS12Attribute,
) -> @JniRuntime.JByteArray? {
  let value = m_pkcs12attribute__encoded.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_pkcs12attribute__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PKCS12Attribute", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PKCS12Attribute#equals(java.lang.Object)>
pub fn PKCS12Attribute::equals(
  self : PKCS12Attribute,
  obj : @JniRuntime.JObject,
) -> Bool {
  let value = m_pkcs12attribute__equals.invoke_bool_obj(
    self.0,
    obj.as_jobject(),
  )
  value
}

///|
let m_pkcs12attribute__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PKCS12Attribute", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PKCS12Attribute#hashCode()>
pub fn PKCS12Attribute::hash_code(self : PKCS12Attribute) -> Int32 {
  let value = m_pkcs12attribute__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_pkcs12attribute__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PKCS12Attribute", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PKCS12Attribute#getName()>
pub fn PKCS12Attribute::name(self : PKCS12Attribute) -> String? {
  let value = m_pkcs12attribute__name.invoke_string_0(self.0)
  value
}

///|
let m_pkcs12attribute__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PKCS12Attribute", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PKCS12Attribute#PKCS12Attribute(byte[])>
pub fn PKCS12Attribute::new(
  encoded : @JniRuntime.JByteArray,
) -> PKCS12Attribute {
  let made = m_pkcs12attribute__new.invoke_new_obj(encoded.as_jobject())
  match made {
    Some(obj) => PKCS12Attribute::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PKCS12Attribute::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pkcs12attribute__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PKCS12Attribute", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PKCS12Attribute#PKCS12Attribute(java.lang.String,%20java.lang.String)>
pub fn PKCS12Attribute::new_string_string(
  name : String,
  value : String,
) -> PKCS12Attribute {
  let args = m_pkcs12attribute__new_string_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, value)
  let made = m_pkcs12attribute__new_string_string.invoke_new(args)
  args.drop_locals()
  m_pkcs12attribute__new_string_string.release_args()
  match made {
    Some(obj) => PKCS12Attribute::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PKCS12Attribute::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pkcs12attribute__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PKCS12Attribute", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PKCS12Attribute#toString()>
pub fn PKCS12Attribute::to_string_(self : PKCS12Attribute) -> String? {
  let value = m_pkcs12attribute__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_pkcs12attribute__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PKCS12Attribute", b"getValue", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PKCS12Attribute#getValue()>
pub fn PKCS12Attribute::value(self : PKCS12Attribute) -> String? {
  let value = m_pkcs12attribute__value.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PKCS12Attribute::cast(
  obj : T,
) -> PKCS12Attribute? {
  @JniRuntime.cast(obj.as_jobject())
}

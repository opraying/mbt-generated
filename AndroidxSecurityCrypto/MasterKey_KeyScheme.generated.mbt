///|
/// Algorithm/Cipher choices used for the master key.
/// signature: Ljava/lang/Enum<Landroidx/security/crypto/MasterKey$KeyScheme;>;
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.KeyScheme>
/// java: androidx.security.crypto.MasterKey$KeyScheme
pub struct MasterKey_KeyScheme(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MasterKey_KeyScheme with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MasterKey_KeyScheme with fn from_jobject(
  obj,
) {
  MasterKey_KeyScheme(obj)
}

///|
pub impl @JniRuntime.JavaObject for MasterKey_KeyScheme with fn static_class_name() {
  Some(b"androidx/security/crypto/MasterKey$KeyScheme")
}

///|
pub impl Eq for MasterKey_KeyScheme with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MasterKey_KeyScheme with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MasterKey_KeyScheme with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MasterKey_KeyScheme with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MasterKey_KeyScheme with Eq::{equal, not_equal}

///|
pub extend MasterKey_KeyScheme with Hash::{hash_combine, hash}

///|
pub extend MasterKey_KeyScheme with Show::{output, to_string}

///|
pub impl @debug.Debug for MasterKey_KeyScheme with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MasterKey_KeyScheme",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MasterKey_KeyScheme with @debug.Debug::{to_repr}

///|
pub(open) trait IsMasterKey_KeyScheme {
  fn as_master_key_key_scheme(Self) -> MasterKey_KeyScheme
}

///|
pub impl IsMasterKey_KeyScheme for MasterKey_KeyScheme with fn as_master_key_key_scheme(
  self,
) {
  self
}

///|
pub extend MasterKey_KeyScheme with IsMasterKey_KeyScheme::{
  as_master_key_key_scheme,
}

///|
pub impl @JavaIo.IsSerializable for MasterKey_KeyScheme with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MasterKey_KeyScheme with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for MasterKey_KeyScheme with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend MasterKey_KeyScheme with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for MasterKey_KeyScheme with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend MasterKey_KeyScheme with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for MasterKey_KeyScheme with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MasterKey_KeyScheme with @JavaLang.IsObject::{as_object}

///|
let f_master_key_key_scheme__aes256_gcm : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/security/crypto/MasterKey$KeyScheme", b"AES256_GCM", b"Landroidx/security/crypto/MasterKey$KeyScheme;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.KeyScheme#AES256_GCM>
pub fn MasterKey_KeyScheme::get_aes256_gcm() -> MasterKey_KeyScheme {
  match f_master_key_key_scheme__aes256_gcm.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MasterKey_KeyScheme::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MasterKey_KeyScheme::from_jobject(obj)
  }
}

///|
let m_master_key_key_scheme__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey$KeyScheme", b"valueOf", b"(Ljava/lang/String;)Landroidx/security/crypto/MasterKey$KeyScheme;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.KeyScheme#valueOf(java.lang.String)>
pub fn MasterKey_KeyScheme::value_of(name : String) -> MasterKey_KeyScheme? {
  let args = m_master_key_key_scheme__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_master_key_key_scheme__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_master_key_key_scheme__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(MasterKey_KeyScheme::from_jobject(obj))
  }
}

///|
let m_master_key_key_scheme__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey$KeyScheme", b"values", b"()[Landroidx/security/crypto/MasterKey$KeyScheme;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.KeyScheme#values()>
pub fn MasterKey_KeyScheme::values() -> @JniRuntime.JObjectArray[
  MasterKey_KeyScheme,
]? {
  let value = m_master_key_key_scheme__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MasterKey_KeyScheme::cast(
  obj : T,
) -> MasterKey_KeyScheme? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn MasterKey_KeyScheme::name(self : MasterKey_KeyScheme) -> String {
  let super_ : @JavaLang.Enum[MasterKey_KeyScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn MasterKey_KeyScheme::ordinal(self : MasterKey_KeyScheme) -> Int32 {
  let super_ : @JavaLang.Enum[MasterKey_KeyScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn MasterKey_KeyScheme::to_string_(self : MasterKey_KeyScheme) -> String {
  let super_ : @JavaLang.Enum[MasterKey_KeyScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MasterKey_KeyScheme::equals(
  self : MasterKey_KeyScheme,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[MasterKey_KeyScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn MasterKey_KeyScheme::hash_code(self : MasterKey_KeyScheme) -> Int32 {
  let super_ : @JavaLang.Enum[MasterKey_KeyScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn MasterKey_KeyScheme::clone(
  self : MasterKey_KeyScheme,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[MasterKey_KeyScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsMasterKey_KeyScheme] MasterKey_KeyScheme::compare_to(
  self : MasterKey_KeyScheme,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[MasterKey_KeyScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_master_key_key_scheme())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn MasterKey_KeyScheme::declaring_class(
  self : MasterKey_KeyScheme,
) -> @JavaLang.Class[MasterKey_KeyScheme] {
  let super_ : @JavaLang.Enum[MasterKey_KeyScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn MasterKey_KeyScheme::finalize(self : MasterKey_KeyScheme) -> Unit {
  let super_ : @JavaLang.Enum[MasterKey_KeyScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

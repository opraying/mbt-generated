///|
/// The encryption scheme to encrypt keys.
/// signature: Ljava/lang/Enum<Landroidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme;>;
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences.PrefKeyEncryptionScheme>
/// java: androidx.security.crypto.EncryptedSharedPreferences$PrefKeyEncryptionScheme
pub struct EncryptedSharedPreferences_PrefKeyEncryptionScheme(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn from_jobject(
  obj,
) {
  EncryptedSharedPreferences_PrefKeyEncryptionScheme(obj)
}

///|
pub impl @JniRuntime.JavaObject for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn static_class_name() {
  Some(
    b"androidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme",
  )
}

///|
pub impl Eq for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EncryptedSharedPreferences_PrefKeyEncryptionScheme with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EncryptedSharedPreferences_PrefKeyEncryptionScheme with Eq::{
  equal,
  not_equal,
}

///|
pub extend EncryptedSharedPreferences_PrefKeyEncryptionScheme with Hash::{
  hash_combine,
  hash,
}

///|
pub extend EncryptedSharedPreferences_PrefKeyEncryptionScheme with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EncryptedSharedPreferences_PrefKeyEncryptionScheme",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EncryptedSharedPreferences_PrefKeyEncryptionScheme with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsEncryptedSharedPreferences_PrefKeyEncryptionScheme {
  fn as_encrypted_shared_preferences_pref_key_encryption_scheme(Self) -> EncryptedSharedPreferences_PrefKeyEncryptionScheme
}

///|
pub impl IsEncryptedSharedPreferences_PrefKeyEncryptionScheme for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn as_encrypted_shared_preferences_pref_key_encryption_scheme(
  self,
) {
  self
}

///|
pub extend EncryptedSharedPreferences_PrefKeyEncryptionScheme with IsEncryptedSharedPreferences_PrefKeyEncryptionScheme::{
  as_encrypted_shared_preferences_pref_key_encryption_scheme,
}

///|
pub impl @JavaIo.IsSerializable for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend EncryptedSharedPreferences_PrefKeyEncryptionScheme with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend EncryptedSharedPreferences_PrefKeyEncryptionScheme with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend EncryptedSharedPreferences_PrefKeyEncryptionScheme with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for EncryptedSharedPreferences_PrefKeyEncryptionScheme with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EncryptedSharedPreferences_PrefKeyEncryptionScheme with @JavaLang.IsObject::{
  as_object,
}

///|
let f_encrypted_shared_preferences_pref_key_encryption_scheme__aes256_siv : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme",
  b"AES256_SIV", b"Landroidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences.PrefKeyEncryptionScheme#AES256_SIV>
pub fn EncryptedSharedPreferences_PrefKeyEncryptionScheme::get_aes256_siv() -> EncryptedSharedPreferences_PrefKeyEncryptionScheme {
  match
    f_encrypted_shared_preferences_pref_key_encryption_scheme__aes256_siv.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      EncryptedSharedPreferences_PrefKeyEncryptionScheme::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      EncryptedSharedPreferences_PrefKeyEncryptionScheme::from_jobject(obj)
  }
}

///|
let m_encrypted_shared_preferences_pref_key_encryption_scheme__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme",
  b"valueOf", b"(Ljava/lang/String;)Landroidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences.PrefKeyEncryptionScheme#valueOf(java.lang.String)>
pub fn EncryptedSharedPreferences_PrefKeyEncryptionScheme::value_of(
  name : String,
) -> EncryptedSharedPreferences_PrefKeyEncryptionScheme? {
  let args = m_encrypted_shared_preferences_pref_key_encryption_scheme__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_encrypted_shared_preferences_pref_key_encryption_scheme__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_encrypted_shared_preferences_pref_key_encryption_scheme__value_of.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(
        EncryptedSharedPreferences_PrefKeyEncryptionScheme::from_jobject(obj),
      )
  }
}

///|
let m_encrypted_shared_preferences_pref_key_encryption_scheme__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme",
  b"values", b"()[Landroidx/security/crypto/EncryptedSharedPreferences$PrefKeyEncryptionScheme;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedSharedPreferences.PrefKeyEncryptionScheme#values()>
pub fn EncryptedSharedPreferences_PrefKeyEncryptionScheme::values() -> @JniRuntime.JObjectArray[
  EncryptedSharedPreferences_PrefKeyEncryptionScheme,
]? {
  let value = m_encrypted_shared_preferences_pref_key_encryption_scheme__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EncryptedSharedPreferences_PrefKeyEncryptionScheme::cast(
  obj : T,
) -> EncryptedSharedPreferences_PrefKeyEncryptionScheme? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn EncryptedSharedPreferences_PrefKeyEncryptionScheme::name(
  self : EncryptedSharedPreferences_PrefKeyEncryptionScheme,
) -> String {
  let super_ : @JavaLang.Enum[
    EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn EncryptedSharedPreferences_PrefKeyEncryptionScheme::ordinal(
  self : EncryptedSharedPreferences_PrefKeyEncryptionScheme,
) -> Int32 {
  let super_ : @JavaLang.Enum[
    EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn EncryptedSharedPreferences_PrefKeyEncryptionScheme::to_string_(
  self : EncryptedSharedPreferences_PrefKeyEncryptionScheme,
) -> String {
  let super_ : @JavaLang.Enum[
    EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EncryptedSharedPreferences_PrefKeyEncryptionScheme::equals(
  self : EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[
    EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn EncryptedSharedPreferences_PrefKeyEncryptionScheme::hash_code(
  self : EncryptedSharedPreferences_PrefKeyEncryptionScheme,
) -> Int32 {
  let super_ : @JavaLang.Enum[
    EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn EncryptedSharedPreferences_PrefKeyEncryptionScheme::clone(
  self : EncryptedSharedPreferences_PrefKeyEncryptionScheme,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[
    EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsEncryptedSharedPreferences_PrefKeyEncryptionScheme] EncryptedSharedPreferences_PrefKeyEncryptionScheme::compare_to(
  self : EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[
    EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(
    o.as_encrypted_shared_preferences_pref_key_encryption_scheme(),
  )
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn EncryptedSharedPreferences_PrefKeyEncryptionScheme::declaring_class(
  self : EncryptedSharedPreferences_PrefKeyEncryptionScheme,
) -> @JavaLang.Class[EncryptedSharedPreferences_PrefKeyEncryptionScheme] {
  let super_ : @JavaLang.Enum[
    EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn EncryptedSharedPreferences_PrefKeyEncryptionScheme::finalize(
  self : EncryptedSharedPreferences_PrefKeyEncryptionScheme,
) -> Unit {
  let super_ : @JavaLang.Enum[
    EncryptedSharedPreferences_PrefKeyEncryptionScheme,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}

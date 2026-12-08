///|
/// The encryption scheme to encrypt files.
/// signature: Ljava/lang/Enum<Landroidx/security/crypto/EncryptedFile$FileEncryptionScheme;>;
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile.FileEncryptionScheme>
/// java: androidx.security.crypto.EncryptedFile$FileEncryptionScheme
pub struct EncryptedFile_FileEncryptionScheme(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EncryptedFile_FileEncryptionScheme with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EncryptedFile_FileEncryptionScheme with fn from_jobject(
  obj,
) {
  EncryptedFile_FileEncryptionScheme(obj)
}

///|
pub impl @JniRuntime.JavaObject for EncryptedFile_FileEncryptionScheme with fn static_class_name() {
  Some(b"androidx/security/crypto/EncryptedFile$FileEncryptionScheme")
}

///|
pub impl Eq for EncryptedFile_FileEncryptionScheme with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EncryptedFile_FileEncryptionScheme with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EncryptedFile_FileEncryptionScheme with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EncryptedFile_FileEncryptionScheme with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EncryptedFile_FileEncryptionScheme with Eq::{equal, not_equal}

///|
pub extend EncryptedFile_FileEncryptionScheme with Hash::{hash_combine, hash}

///|
pub extend EncryptedFile_FileEncryptionScheme with Show::{output, to_string}

///|
pub impl @debug.Debug for EncryptedFile_FileEncryptionScheme with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EncryptedFile_FileEncryptionScheme",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EncryptedFile_FileEncryptionScheme with @debug.Debug::{to_repr}

///|
pub(open) trait IsEncryptedFile_FileEncryptionScheme {
  fn as_encrypted_file_file_encryption_scheme(Self) -> EncryptedFile_FileEncryptionScheme
}

///|
pub impl IsEncryptedFile_FileEncryptionScheme for EncryptedFile_FileEncryptionScheme with fn as_encrypted_file_file_encryption_scheme(
  self,
) {
  self
}

///|
pub extend EncryptedFile_FileEncryptionScheme with IsEncryptedFile_FileEncryptionScheme::{
  as_encrypted_file_file_encryption_scheme,
}

///|
pub impl @JavaIo.IsSerializable for EncryptedFile_FileEncryptionScheme with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend EncryptedFile_FileEncryptionScheme with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for EncryptedFile_FileEncryptionScheme with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend EncryptedFile_FileEncryptionScheme with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for EncryptedFile_FileEncryptionScheme with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend EncryptedFile_FileEncryptionScheme with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for EncryptedFile_FileEncryptionScheme with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EncryptedFile_FileEncryptionScheme with @JavaLang.IsObject::{
  as_object,
}

///|
let f_encrypted_file_file_encryption_scheme__aes256_gcm_hkdf_4kb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/security/crypto/EncryptedFile$FileEncryptionScheme", b"AES256_GCM_HKDF_4KB",
  b"Landroidx/security/crypto/EncryptedFile$FileEncryptionScheme;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile.FileEncryptionScheme#AES256_GCM_HKDF_4KB>
pub fn EncryptedFile_FileEncryptionScheme::get_aes256_gcm_hkdf_4kb() -> EncryptedFile_FileEncryptionScheme {
  match
    f_encrypted_file_file_encryption_scheme__aes256_gcm_hkdf_4kb.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      EncryptedFile_FileEncryptionScheme::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => EncryptedFile_FileEncryptionScheme::from_jobject(obj)
  }
}

///|
let m_encrypted_file_file_encryption_scheme__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedFile$FileEncryptionScheme", b"valueOf", b"(Ljava/lang/String;)Landroidx/security/crypto/EncryptedFile$FileEncryptionScheme;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile.FileEncryptionScheme#valueOf(java.lang.String)>
pub fn EncryptedFile_FileEncryptionScheme::value_of(
  name : String,
) -> EncryptedFile_FileEncryptionScheme? {
  let args = m_encrypted_file_file_encryption_scheme__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_encrypted_file_file_encryption_scheme__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_encrypted_file_file_encryption_scheme__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(EncryptedFile_FileEncryptionScheme::from_jobject(obj))
  }
}

///|
let m_encrypted_file_file_encryption_scheme__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/EncryptedFile$FileEncryptionScheme", b"values", b"()[Landroidx/security/crypto/EncryptedFile$FileEncryptionScheme;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/EncryptedFile.FileEncryptionScheme#values()>
pub fn EncryptedFile_FileEncryptionScheme::values() -> @JniRuntime.JObjectArray[
  EncryptedFile_FileEncryptionScheme,
]? {
  let value = m_encrypted_file_file_encryption_scheme__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EncryptedFile_FileEncryptionScheme::cast(
  obj : T,
) -> EncryptedFile_FileEncryptionScheme? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn EncryptedFile_FileEncryptionScheme::name(
  self : EncryptedFile_FileEncryptionScheme,
) -> String {
  let super_ : @JavaLang.Enum[EncryptedFile_FileEncryptionScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn EncryptedFile_FileEncryptionScheme::ordinal(
  self : EncryptedFile_FileEncryptionScheme,
) -> Int32 {
  let super_ : @JavaLang.Enum[EncryptedFile_FileEncryptionScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn EncryptedFile_FileEncryptionScheme::to_string_(
  self : EncryptedFile_FileEncryptionScheme,
) -> String {
  let super_ : @JavaLang.Enum[EncryptedFile_FileEncryptionScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EncryptedFile_FileEncryptionScheme::equals(
  self : EncryptedFile_FileEncryptionScheme,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[EncryptedFile_FileEncryptionScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn EncryptedFile_FileEncryptionScheme::hash_code(
  self : EncryptedFile_FileEncryptionScheme,
) -> Int32 {
  let super_ : @JavaLang.Enum[EncryptedFile_FileEncryptionScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn EncryptedFile_FileEncryptionScheme::clone(
  self : EncryptedFile_FileEncryptionScheme,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[EncryptedFile_FileEncryptionScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsEncryptedFile_FileEncryptionScheme] EncryptedFile_FileEncryptionScheme::compare_to(
  self : EncryptedFile_FileEncryptionScheme,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[EncryptedFile_FileEncryptionScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_encrypted_file_file_encryption_scheme())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn EncryptedFile_FileEncryptionScheme::declaring_class(
  self : EncryptedFile_FileEncryptionScheme,
) -> @JavaLang.Class[EncryptedFile_FileEncryptionScheme] {
  let super_ : @JavaLang.Enum[EncryptedFile_FileEncryptionScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn EncryptedFile_FileEncryptionScheme::finalize(
  self : EncryptedFile_FileEncryptionScheme,
) -> Unit {
  let super_ : @JavaLang.Enum[EncryptedFile_FileEncryptionScheme] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

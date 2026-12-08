///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/AlphabeticIndex$Bucket$LabelType;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket.LabelType>
/// java: android.icu.text.AlphabeticIndex$Bucket$LabelType
pub struct AlphabeticIndex_Bucket_LabelType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlphabeticIndex_Bucket_LabelType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlphabeticIndex_Bucket_LabelType with fn from_jobject(
  obj,
) {
  AlphabeticIndex_Bucket_LabelType(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlphabeticIndex_Bucket_LabelType with fn static_class_name() {
  Some(b"android/icu/text/AlphabeticIndex$Bucket$LabelType")
}

///|
pub impl Eq for AlphabeticIndex_Bucket_LabelType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlphabeticIndex_Bucket_LabelType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlphabeticIndex_Bucket_LabelType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlphabeticIndex_Bucket_LabelType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlphabeticIndex_Bucket_LabelType with Eq::{equal, not_equal}

///|
pub extend AlphabeticIndex_Bucket_LabelType with Hash::{hash_combine, hash}

///|
pub extend AlphabeticIndex_Bucket_LabelType with Show::{output, to_string}

///|
pub impl @debug.Debug for AlphabeticIndex_Bucket_LabelType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlphabeticIndex_Bucket_LabelType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlphabeticIndex_Bucket_LabelType with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlphabeticIndex_Bucket_LabelType {
  fn as_alphabetic_index_bucket_label_type(Self) -> AlphabeticIndex_Bucket_LabelType
}

///|
pub impl IsAlphabeticIndex_Bucket_LabelType for AlphabeticIndex_Bucket_LabelType with fn as_alphabetic_index_bucket_label_type(
  self,
) {
  self
}

///|
pub extend AlphabeticIndex_Bucket_LabelType with IsAlphabeticIndex_Bucket_LabelType::{
  as_alphabetic_index_bucket_label_type,
}

///|
pub impl @JavaIo.IsSerializable for AlphabeticIndex_Bucket_LabelType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_Bucket_LabelType with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for AlphabeticIndex_Bucket_LabelType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_Bucket_LabelType with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for AlphabeticIndex_Bucket_LabelType with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_Bucket_LabelType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for AlphabeticIndex_Bucket_LabelType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_Bucket_LabelType with @JavaLang.IsObject::{as_object}

///|
let f_alphabetic_index_bucket_label_type__inflow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket$LabelType", b"INFLOW", b"Landroid/icu/text/AlphabeticIndex$Bucket$LabelType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket.LabelType#INFLOW>
pub fn AlphabeticIndex_Bucket_LabelType::get_inflow() -> AlphabeticIndex_Bucket_LabelType {
  match f_alphabetic_index_bucket_label_type__inflow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AlphabeticIndex_Bucket_LabelType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlphabeticIndex_Bucket_LabelType::from_jobject(obj)
  }
}

///|
let f_alphabetic_index_bucket_label_type__normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket$LabelType", b"NORMAL", b"Landroid/icu/text/AlphabeticIndex$Bucket$LabelType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket.LabelType#NORMAL>
pub fn AlphabeticIndex_Bucket_LabelType::get_normal() -> AlphabeticIndex_Bucket_LabelType {
  match f_alphabetic_index_bucket_label_type__normal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AlphabeticIndex_Bucket_LabelType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlphabeticIndex_Bucket_LabelType::from_jobject(obj)
  }
}

///|
let f_alphabetic_index_bucket_label_type__overflow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket$LabelType", b"OVERFLOW", b"Landroid/icu/text/AlphabeticIndex$Bucket$LabelType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket.LabelType#OVERFLOW>
pub fn AlphabeticIndex_Bucket_LabelType::get_overflow() -> AlphabeticIndex_Bucket_LabelType {
  match f_alphabetic_index_bucket_label_type__overflow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AlphabeticIndex_Bucket_LabelType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlphabeticIndex_Bucket_LabelType::from_jobject(obj)
  }
}

///|
let f_alphabetic_index_bucket_label_type__underflow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket$LabelType", b"UNDERFLOW", b"Landroid/icu/text/AlphabeticIndex$Bucket$LabelType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket.LabelType#UNDERFLOW>
pub fn AlphabeticIndex_Bucket_LabelType::get_underflow() -> AlphabeticIndex_Bucket_LabelType {
  match f_alphabetic_index_bucket_label_type__underflow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AlphabeticIndex_Bucket_LabelType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlphabeticIndex_Bucket_LabelType::from_jobject(obj)
  }
}

///|
let m_alphabetic_index_bucket_label_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket$LabelType", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/AlphabeticIndex$Bucket$LabelType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket.LabelType#valueOf(java.lang.String)>
pub fn AlphabeticIndex_Bucket_LabelType::value_of(
  name : String,
) -> AlphabeticIndex_Bucket_LabelType? {
  let args = m_alphabetic_index_bucket_label_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_alphabetic_index_bucket_label_type__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_alphabetic_index_bucket_label_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex_Bucket_LabelType::from_jobject(obj))
  }
}

///|
let m_alphabetic_index_bucket_label_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket$LabelType", b"values", b"()[Landroid/icu/text/AlphabeticIndex$Bucket$LabelType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket.LabelType#values()>
pub fn AlphabeticIndex_Bucket_LabelType::values() -> @JniRuntime.JObjectArray[
  AlphabeticIndex_Bucket_LabelType,
]? {
  let value = m_alphabetic_index_bucket_label_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AlphabeticIndex_Bucket_LabelType::cast(
  obj : T,
) -> AlphabeticIndex_Bucket_LabelType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn AlphabeticIndex_Bucket_LabelType::name(
  self : AlphabeticIndex_Bucket_LabelType,
) -> String {
  let super_ : @JavaLang.Enum[AlphabeticIndex_Bucket_LabelType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn AlphabeticIndex_Bucket_LabelType::ordinal(
  self : AlphabeticIndex_Bucket_LabelType,
) -> Int32 {
  let super_ : @JavaLang.Enum[AlphabeticIndex_Bucket_LabelType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn AlphabeticIndex_Bucket_LabelType::to_string_(
  self : AlphabeticIndex_Bucket_LabelType,
) -> String {
  let super_ : @JavaLang.Enum[AlphabeticIndex_Bucket_LabelType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AlphabeticIndex_Bucket_LabelType::equals(
  self : AlphabeticIndex_Bucket_LabelType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[AlphabeticIndex_Bucket_LabelType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn AlphabeticIndex_Bucket_LabelType::hash_code(
  self : AlphabeticIndex_Bucket_LabelType,
) -> Int32 {
  let super_ : @JavaLang.Enum[AlphabeticIndex_Bucket_LabelType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn AlphabeticIndex_Bucket_LabelType::clone(
  self : AlphabeticIndex_Bucket_LabelType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[AlphabeticIndex_Bucket_LabelType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsAlphabeticIndex_Bucket_LabelType] AlphabeticIndex_Bucket_LabelType::compare_to(
  self : AlphabeticIndex_Bucket_LabelType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[AlphabeticIndex_Bucket_LabelType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_alphabetic_index_bucket_label_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn AlphabeticIndex_Bucket_LabelType::declaring_class(
  self : AlphabeticIndex_Bucket_LabelType,
) -> @JavaLang.Class[AlphabeticIndex_Bucket_LabelType] {
  let super_ : @JavaLang.Enum[AlphabeticIndex_Bucket_LabelType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn AlphabeticIndex_Bucket_LabelType::finalize(
  self : AlphabeticIndex_Bucket_LabelType,
) -> Unit {
  let super_ : @JavaLang.Enum[AlphabeticIndex_Bucket_LabelType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/PluralRules$PluralType;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules.PluralType>
/// java: android.icu.text.PluralRules$PluralType
pub struct PluralRules_PluralType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PluralRules_PluralType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PluralRules_PluralType with fn from_jobject(
  obj,
) {
  PluralRules_PluralType(obj)
}

///|
pub impl @JniRuntime.JavaObject for PluralRules_PluralType with fn static_class_name() {
  Some(b"android/icu/text/PluralRules$PluralType")
}

///|
pub impl Eq for PluralRules_PluralType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PluralRules_PluralType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PluralRules_PluralType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PluralRules_PluralType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PluralRules_PluralType with Eq::{equal, not_equal}

///|
pub extend PluralRules_PluralType with Hash::{hash_combine, hash}

///|
pub extend PluralRules_PluralType with Show::{output, to_string}

///|
pub impl @debug.Debug for PluralRules_PluralType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PluralRules_PluralType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PluralRules_PluralType with @debug.Debug::{to_repr}

///|
pub(open) trait IsPluralRules_PluralType {
  fn as_plural_rules_plural_type(Self) -> PluralRules_PluralType
}

///|
pub impl IsPluralRules_PluralType for PluralRules_PluralType with fn as_plural_rules_plural_type(
  self,
) {
  self
}

///|
pub extend PluralRules_PluralType with IsPluralRules_PluralType::{
  as_plural_rules_plural_type,
}

///|
pub impl @JavaIo.IsSerializable for PluralRules_PluralType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PluralRules_PluralType with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for PluralRules_PluralType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend PluralRules_PluralType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for PluralRules_PluralType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend PluralRules_PluralType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for PluralRules_PluralType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PluralRules_PluralType with @JavaLang.IsObject::{as_object}

///|
let f_plural_rules_plural_type__cardinal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/PluralRules$PluralType", b"CARDINAL", b"Landroid/icu/text/PluralRules$PluralType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules.PluralType#CARDINAL>
pub fn PluralRules_PluralType::get_cardinal() -> PluralRules_PluralType {
  match f_plural_rules_plural_type__cardinal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PluralRules_PluralType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PluralRules_PluralType::from_jobject(obj)
  }
}

///|
let f_plural_rules_plural_type__ordinal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/PluralRules$PluralType", b"ORDINAL", b"Landroid/icu/text/PluralRules$PluralType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules.PluralType#ORDINAL>
pub fn PluralRules_PluralType::get_ordinal() -> PluralRules_PluralType {
  match f_plural_rules_plural_type__ordinal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PluralRules_PluralType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PluralRules_PluralType::from_jobject(obj)
  }
}

///|
let m_plural_rules_plural_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules$PluralType", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/PluralRules$PluralType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules.PluralType#valueOf(java.lang.String)>
pub fn PluralRules_PluralType::value_of(
  name : String,
) -> PluralRules_PluralType? {
  let args = m_plural_rules_plural_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_plural_rules_plural_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_plural_rules_plural_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(PluralRules_PluralType::from_jobject(obj))
  }
}

///|
let m_plural_rules_plural_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/PluralRules$PluralType", b"values", b"()[Landroid/icu/text/PluralRules$PluralType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/PluralRules.PluralType#values()>
pub fn PluralRules_PluralType::values() -> @JniRuntime.JObjectArray[
  PluralRules_PluralType,
]? {
  let value = m_plural_rules_plural_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PluralRules_PluralType::cast(
  obj : T,
) -> PluralRules_PluralType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn PluralRules_PluralType::name(self : PluralRules_PluralType) -> String {
  let super_ : @JavaLang.Enum[PluralRules_PluralType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn PluralRules_PluralType::ordinal(self : PluralRules_PluralType) -> Int32 {
  let super_ : @JavaLang.Enum[PluralRules_PluralType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn PluralRules_PluralType::to_string_(
  self : PluralRules_PluralType,
) -> String {
  let super_ : @JavaLang.Enum[PluralRules_PluralType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PluralRules_PluralType::equals(
  self : PluralRules_PluralType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[PluralRules_PluralType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn PluralRules_PluralType::hash_code(
  self : PluralRules_PluralType,
) -> Int32 {
  let super_ : @JavaLang.Enum[PluralRules_PluralType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn PluralRules_PluralType::clone(
  self : PluralRules_PluralType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[PluralRules_PluralType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsPluralRules_PluralType] PluralRules_PluralType::compare_to(
  self : PluralRules_PluralType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[PluralRules_PluralType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_plural_rules_plural_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn PluralRules_PluralType::declaring_class(
  self : PluralRules_PluralType,
) -> @JavaLang.Class[PluralRules_PluralType] {
  let super_ : @JavaLang.Enum[PluralRules_PluralType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn PluralRules_PluralType::finalize(self : PluralRules_PluralType) -> Unit {
  let super_ : @JavaLang.Enum[PluralRules_PluralType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

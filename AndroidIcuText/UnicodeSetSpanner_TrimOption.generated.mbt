///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/UnicodeSetSpanner$TrimOption;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.TrimOption>
/// java: android.icu.text.UnicodeSetSpanner$TrimOption
pub struct UnicodeSetSpanner_TrimOption(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnicodeSetSpanner_TrimOption with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSetSpanner_TrimOption with fn from_jobject(
  obj,
) {
  UnicodeSetSpanner_TrimOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSetSpanner_TrimOption with fn static_class_name() {
  Some(b"android/icu/text/UnicodeSetSpanner$TrimOption")
}

///|
pub impl Eq for UnicodeSetSpanner_TrimOption with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnicodeSetSpanner_TrimOption with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnicodeSetSpanner_TrimOption with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnicodeSetSpanner_TrimOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnicodeSetSpanner_TrimOption with Eq::{equal, not_equal}

///|
pub extend UnicodeSetSpanner_TrimOption with Hash::{hash_combine, hash}

///|
pub extend UnicodeSetSpanner_TrimOption with Show::{output, to_string}

///|
pub impl @debug.Debug for UnicodeSetSpanner_TrimOption with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnicodeSetSpanner_TrimOption",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnicodeSetSpanner_TrimOption with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnicodeSetSpanner_TrimOption {
  fn as_unicode_set_spanner_trim_option(Self) -> UnicodeSetSpanner_TrimOption
}

///|
pub impl IsUnicodeSetSpanner_TrimOption for UnicodeSetSpanner_TrimOption with fn as_unicode_set_spanner_trim_option(
  self,
) {
  self
}

///|
pub extend UnicodeSetSpanner_TrimOption with IsUnicodeSetSpanner_TrimOption::{
  as_unicode_set_spanner_trim_option,
}

///|
pub impl @JavaIo.IsSerializable for UnicodeSetSpanner_TrimOption with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UnicodeSetSpanner_TrimOption with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for UnicodeSetSpanner_TrimOption with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend UnicodeSetSpanner_TrimOption with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for UnicodeSetSpanner_TrimOption with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend UnicodeSetSpanner_TrimOption with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for UnicodeSetSpanner_TrimOption with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnicodeSetSpanner_TrimOption with @JavaLang.IsObject::{as_object}

///|
let f_unicode_set_spanner_trim_option__both : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSetSpanner$TrimOption", b"BOTH", b"Landroid/icu/text/UnicodeSetSpanner$TrimOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.TrimOption#BOTH>
pub fn UnicodeSetSpanner_TrimOption::get_both() -> UnicodeSetSpanner_TrimOption {
  match f_unicode_set_spanner_trim_option__both.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSetSpanner_TrimOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSetSpanner_TrimOption::from_jobject(obj)
  }
}

///|
let f_unicode_set_spanner_trim_option__leading : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSetSpanner$TrimOption", b"LEADING", b"Landroid/icu/text/UnicodeSetSpanner$TrimOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.TrimOption#LEADING>
pub fn UnicodeSetSpanner_TrimOption::get_leading() -> UnicodeSetSpanner_TrimOption {
  match f_unicode_set_spanner_trim_option__leading.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSetSpanner_TrimOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSetSpanner_TrimOption::from_jobject(obj)
  }
}

///|
let f_unicode_set_spanner_trim_option__trailing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSetSpanner$TrimOption", b"TRAILING", b"Landroid/icu/text/UnicodeSetSpanner$TrimOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.TrimOption#TRAILING>
pub fn UnicodeSetSpanner_TrimOption::get_trailing() -> UnicodeSetSpanner_TrimOption {
  match f_unicode_set_spanner_trim_option__trailing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSetSpanner_TrimOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSetSpanner_TrimOption::from_jobject(obj)
  }
}

///|
let m_unicode_set_spanner_trim_option__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetSpanner$TrimOption", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/UnicodeSetSpanner$TrimOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.TrimOption#valueOf(java.lang.String)>
pub fn UnicodeSetSpanner_TrimOption::value_of(
  name : String,
) -> UnicodeSetSpanner_TrimOption? {
  let args = m_unicode_set_spanner_trim_option__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_unicode_set_spanner_trim_option__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_unicode_set_spanner_trim_option__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(UnicodeSetSpanner_TrimOption::from_jobject(obj))
  }
}

///|
let m_unicode_set_spanner_trim_option__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetSpanner$TrimOption", b"values", b"()[Landroid/icu/text/UnicodeSetSpanner$TrimOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.TrimOption#values()>
pub fn UnicodeSetSpanner_TrimOption::values() -> @JniRuntime.JObjectArray[
  UnicodeSetSpanner_TrimOption,
]? {
  let value = m_unicode_set_spanner_trim_option__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnicodeSetSpanner_TrimOption::cast(
  obj : T,
) -> UnicodeSetSpanner_TrimOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn UnicodeSetSpanner_TrimOption::name(
  self : UnicodeSetSpanner_TrimOption,
) -> String {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_TrimOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn UnicodeSetSpanner_TrimOption::ordinal(
  self : UnicodeSetSpanner_TrimOption,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_TrimOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn UnicodeSetSpanner_TrimOption::to_string_(
  self : UnicodeSetSpanner_TrimOption,
) -> String {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_TrimOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UnicodeSetSpanner_TrimOption::equals(
  self : UnicodeSetSpanner_TrimOption,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_TrimOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn UnicodeSetSpanner_TrimOption::hash_code(
  self : UnicodeSetSpanner_TrimOption,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_TrimOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn UnicodeSetSpanner_TrimOption::clone(
  self : UnicodeSetSpanner_TrimOption,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_TrimOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsUnicodeSetSpanner_TrimOption] UnicodeSetSpanner_TrimOption::compare_to(
  self : UnicodeSetSpanner_TrimOption,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_TrimOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_unicode_set_spanner_trim_option())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn UnicodeSetSpanner_TrimOption::declaring_class(
  self : UnicodeSetSpanner_TrimOption,
) -> @JavaLang.Class[UnicodeSetSpanner_TrimOption] {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_TrimOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn UnicodeSetSpanner_TrimOption::finalize(
  self : UnicodeSetSpanner_TrimOption,
) -> Unit {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_TrimOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

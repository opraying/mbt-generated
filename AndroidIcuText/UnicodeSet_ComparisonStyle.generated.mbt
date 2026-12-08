///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/UnicodeSet$ComparisonStyle;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.ComparisonStyle>
/// java: android.icu.text.UnicodeSet$ComparisonStyle
pub struct UnicodeSet_ComparisonStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnicodeSet_ComparisonStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSet_ComparisonStyle with fn from_jobject(
  obj,
) {
  UnicodeSet_ComparisonStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSet_ComparisonStyle with fn static_class_name() {
  Some(b"android/icu/text/UnicodeSet$ComparisonStyle")
}

///|
pub impl Eq for UnicodeSet_ComparisonStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnicodeSet_ComparisonStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnicodeSet_ComparisonStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnicodeSet_ComparisonStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnicodeSet_ComparisonStyle with Eq::{equal, not_equal}

///|
pub extend UnicodeSet_ComparisonStyle with Hash::{hash_combine, hash}

///|
pub extend UnicodeSet_ComparisonStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for UnicodeSet_ComparisonStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnicodeSet_ComparisonStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnicodeSet_ComparisonStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnicodeSet_ComparisonStyle {
  fn as_unicode_set_comparison_style(Self) -> UnicodeSet_ComparisonStyle
}

///|
pub impl IsUnicodeSet_ComparisonStyle for UnicodeSet_ComparisonStyle with fn as_unicode_set_comparison_style(
  self,
) {
  self
}

///|
pub extend UnicodeSet_ComparisonStyle with IsUnicodeSet_ComparisonStyle::{
  as_unicode_set_comparison_style,
}

///|
pub impl @JavaIo.IsSerializable for UnicodeSet_ComparisonStyle with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UnicodeSet_ComparisonStyle with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for UnicodeSet_ComparisonStyle with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend UnicodeSet_ComparisonStyle with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for UnicodeSet_ComparisonStyle with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend UnicodeSet_ComparisonStyle with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for UnicodeSet_ComparisonStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnicodeSet_ComparisonStyle with @JavaLang.IsObject::{as_object}

///|
let f_unicode_set_comparison_style__lexicographic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet$ComparisonStyle", b"LEXICOGRAPHIC", b"Landroid/icu/text/UnicodeSet$ComparisonStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.ComparisonStyle#LEXICOGRAPHIC>
pub fn UnicodeSet_ComparisonStyle::get_lexicographic() -> UnicodeSet_ComparisonStyle {
  match f_unicode_set_comparison_style__lexicographic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSet_ComparisonStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSet_ComparisonStyle::from_jobject(obj)
  }
}

///|
let f_unicode_set_comparison_style__longer_first : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet$ComparisonStyle", b"LONGER_FIRST", b"Landroid/icu/text/UnicodeSet$ComparisonStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.ComparisonStyle#LONGER_FIRST>
pub fn UnicodeSet_ComparisonStyle::get_longer_first() -> UnicodeSet_ComparisonStyle {
  match f_unicode_set_comparison_style__longer_first.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSet_ComparisonStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSet_ComparisonStyle::from_jobject(obj)
  }
}

///|
let f_unicode_set_comparison_style__shorter_first : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet$ComparisonStyle", b"SHORTER_FIRST", b"Landroid/icu/text/UnicodeSet$ComparisonStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.ComparisonStyle#SHORTER_FIRST>
pub fn UnicodeSet_ComparisonStyle::get_shorter_first() -> UnicodeSet_ComparisonStyle {
  match f_unicode_set_comparison_style__shorter_first.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSet_ComparisonStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSet_ComparisonStyle::from_jobject(obj)
  }
}

///|
let m_unicode_set_comparison_style__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet$ComparisonStyle", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/UnicodeSet$ComparisonStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.ComparisonStyle#valueOf(java.lang.String)>
pub fn UnicodeSet_ComparisonStyle::value_of(
  name : String,
) -> UnicodeSet_ComparisonStyle? {
  let args = m_unicode_set_comparison_style__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_unicode_set_comparison_style__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_unicode_set_comparison_style__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(UnicodeSet_ComparisonStyle::from_jobject(obj))
  }
}

///|
let m_unicode_set_comparison_style__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet$ComparisonStyle", b"values", b"()[Landroid/icu/text/UnicodeSet$ComparisonStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.ComparisonStyle#values()>
pub fn UnicodeSet_ComparisonStyle::values() -> @JniRuntime.JObjectArray[
  UnicodeSet_ComparisonStyle,
]? {
  let value = m_unicode_set_comparison_style__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnicodeSet_ComparisonStyle::cast(
  obj : T,
) -> UnicodeSet_ComparisonStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn UnicodeSet_ComparisonStyle::name(
  self : UnicodeSet_ComparisonStyle,
) -> String {
  let super_ : @JavaLang.Enum[UnicodeSet_ComparisonStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn UnicodeSet_ComparisonStyle::ordinal(
  self : UnicodeSet_ComparisonStyle,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSet_ComparisonStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn UnicodeSet_ComparisonStyle::to_string_(
  self : UnicodeSet_ComparisonStyle,
) -> String {
  let super_ : @JavaLang.Enum[UnicodeSet_ComparisonStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UnicodeSet_ComparisonStyle::equals(
  self : UnicodeSet_ComparisonStyle,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[UnicodeSet_ComparisonStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn UnicodeSet_ComparisonStyle::hash_code(
  self : UnicodeSet_ComparisonStyle,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSet_ComparisonStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn UnicodeSet_ComparisonStyle::clone(
  self : UnicodeSet_ComparisonStyle,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[UnicodeSet_ComparisonStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsUnicodeSet_ComparisonStyle] UnicodeSet_ComparisonStyle::compare_to(
  self : UnicodeSet_ComparisonStyle,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSet_ComparisonStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_unicode_set_comparison_style())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn UnicodeSet_ComparisonStyle::declaring_class(
  self : UnicodeSet_ComparisonStyle,
) -> @JavaLang.Class[UnicodeSet_ComparisonStyle] {
  let super_ : @JavaLang.Enum[UnicodeSet_ComparisonStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn UnicodeSet_ComparisonStyle::finalize(
  self : UnicodeSet_ComparisonStyle,
) -> Unit {
  let super_ : @JavaLang.Enum[UnicodeSet_ComparisonStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

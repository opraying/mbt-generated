///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/CompactDecimalFormat$CompactStyle;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/CompactDecimalFormat.CompactStyle>
/// java: android.icu.text.CompactDecimalFormat$CompactStyle
pub struct CompactDecimalFormat_CompactStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CompactDecimalFormat_CompactStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CompactDecimalFormat_CompactStyle with fn from_jobject(
  obj,
) {
  CompactDecimalFormat_CompactStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for CompactDecimalFormat_CompactStyle with fn static_class_name() {
  Some(b"android/icu/text/CompactDecimalFormat$CompactStyle")
}

///|
pub impl Eq for CompactDecimalFormat_CompactStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CompactDecimalFormat_CompactStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CompactDecimalFormat_CompactStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CompactDecimalFormat_CompactStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CompactDecimalFormat_CompactStyle with Eq::{equal, not_equal}

///|
pub extend CompactDecimalFormat_CompactStyle with Hash::{hash_combine, hash}

///|
pub extend CompactDecimalFormat_CompactStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for CompactDecimalFormat_CompactStyle with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CompactDecimalFormat_CompactStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CompactDecimalFormat_CompactStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsCompactDecimalFormat_CompactStyle {
  fn as_compact_decimal_format_compact_style(Self) -> CompactDecimalFormat_CompactStyle
}

///|
pub impl IsCompactDecimalFormat_CompactStyle for CompactDecimalFormat_CompactStyle with fn as_compact_decimal_format_compact_style(
  self,
) {
  self
}

///|
pub extend CompactDecimalFormat_CompactStyle with IsCompactDecimalFormat_CompactStyle::{
  as_compact_decimal_format_compact_style,
}

///|
pub impl @JavaIo.IsSerializable for CompactDecimalFormat_CompactStyle with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat_CompactStyle with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for CompactDecimalFormat_CompactStyle with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat_CompactStyle with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for CompactDecimalFormat_CompactStyle with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat_CompactStyle with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for CompactDecimalFormat_CompactStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat_CompactStyle with @JavaLang.IsObject::{
  as_object,
}

///|
let f_compact_decimal_format_compact_style__long : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/CompactDecimalFormat$CompactStyle", b"LONG", b"Landroid/icu/text/CompactDecimalFormat$CompactStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CompactDecimalFormat.CompactStyle#LONG>
pub fn CompactDecimalFormat_CompactStyle::get_long() -> CompactDecimalFormat_CompactStyle {
  match f_compact_decimal_format_compact_style__long.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CompactDecimalFormat_CompactStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CompactDecimalFormat_CompactStyle::from_jobject(obj)
  }
}

///|
let f_compact_decimal_format_compact_style__short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/CompactDecimalFormat$CompactStyle", b"SHORT", b"Landroid/icu/text/CompactDecimalFormat$CompactStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CompactDecimalFormat.CompactStyle#SHORT>
pub fn CompactDecimalFormat_CompactStyle::get_short() -> CompactDecimalFormat_CompactStyle {
  match f_compact_decimal_format_compact_style__short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CompactDecimalFormat_CompactStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CompactDecimalFormat_CompactStyle::from_jobject(obj)
  }
}

///|
let m_compact_decimal_format_compact_style__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CompactDecimalFormat$CompactStyle", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/CompactDecimalFormat$CompactStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CompactDecimalFormat.CompactStyle#valueOf(java.lang.String)>
pub fn CompactDecimalFormat_CompactStyle::value_of(
  name : String,
) -> CompactDecimalFormat_CompactStyle? {
  let args = m_compact_decimal_format_compact_style__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_compact_decimal_format_compact_style__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_compact_decimal_format_compact_style__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(CompactDecimalFormat_CompactStyle::from_jobject(obj))
  }
}

///|
let m_compact_decimal_format_compact_style__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CompactDecimalFormat$CompactStyle", b"values", b"()[Landroid/icu/text/CompactDecimalFormat$CompactStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CompactDecimalFormat.CompactStyle#values()>
pub fn CompactDecimalFormat_CompactStyle::values() -> @JniRuntime.JObjectArray[
  CompactDecimalFormat_CompactStyle,
]? {
  let value = m_compact_decimal_format_compact_style__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CompactDecimalFormat_CompactStyle::cast(
  obj : T,
) -> CompactDecimalFormat_CompactStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn CompactDecimalFormat_CompactStyle::name(
  self : CompactDecimalFormat_CompactStyle,
) -> String {
  let super_ : @JavaLang.Enum[CompactDecimalFormat_CompactStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn CompactDecimalFormat_CompactStyle::ordinal(
  self : CompactDecimalFormat_CompactStyle,
) -> Int32 {
  let super_ : @JavaLang.Enum[CompactDecimalFormat_CompactStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn CompactDecimalFormat_CompactStyle::to_string_(
  self : CompactDecimalFormat_CompactStyle,
) -> String {
  let super_ : @JavaLang.Enum[CompactDecimalFormat_CompactStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CompactDecimalFormat_CompactStyle::equals(
  self : CompactDecimalFormat_CompactStyle,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[CompactDecimalFormat_CompactStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn CompactDecimalFormat_CompactStyle::hash_code(
  self : CompactDecimalFormat_CompactStyle,
) -> Int32 {
  let super_ : @JavaLang.Enum[CompactDecimalFormat_CompactStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn CompactDecimalFormat_CompactStyle::clone(
  self : CompactDecimalFormat_CompactStyle,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[CompactDecimalFormat_CompactStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsCompactDecimalFormat_CompactStyle] CompactDecimalFormat_CompactStyle::compare_to(
  self : CompactDecimalFormat_CompactStyle,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[CompactDecimalFormat_CompactStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_compact_decimal_format_compact_style())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn CompactDecimalFormat_CompactStyle::declaring_class(
  self : CompactDecimalFormat_CompactStyle,
) -> @JavaLang.Class[CompactDecimalFormat_CompactStyle] {
  let super_ : @JavaLang.Enum[CompactDecimalFormat_CompactStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn CompactDecimalFormat_CompactStyle::finalize(
  self : CompactDecimalFormat_CompactStyle,
) -> Unit {
  let super_ : @JavaLang.Enum[CompactDecimalFormat_CompactStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

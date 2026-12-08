///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/RelativeDateTimeFormatter$Style;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Style>
/// java: android.icu.text.RelativeDateTimeFormatter$Style
pub struct RelativeDateTimeFormatter_Style(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_Style with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_Style with fn from_jobject(
  obj,
) {
  RelativeDateTimeFormatter_Style(obj)
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_Style with fn static_class_name() {
  Some(b"android/icu/text/RelativeDateTimeFormatter$Style")
}

///|
pub impl Eq for RelativeDateTimeFormatter_Style with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RelativeDateTimeFormatter_Style with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RelativeDateTimeFormatter_Style with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RelativeDateTimeFormatter_Style with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RelativeDateTimeFormatter_Style with Eq::{equal, not_equal}

///|
pub extend RelativeDateTimeFormatter_Style with Hash::{hash_combine, hash}

///|
pub extend RelativeDateTimeFormatter_Style with Show::{output, to_string}

///|
pub impl @debug.Debug for RelativeDateTimeFormatter_Style with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RelativeDateTimeFormatter_Style",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RelativeDateTimeFormatter_Style with @debug.Debug::{to_repr}

///|
pub(open) trait IsRelativeDateTimeFormatter_Style {
  fn as_relative_date_time_formatter_style(Self) -> RelativeDateTimeFormatter_Style
}

///|
pub impl IsRelativeDateTimeFormatter_Style for RelativeDateTimeFormatter_Style with fn as_relative_date_time_formatter_style(
  self,
) {
  self
}

///|
pub extend RelativeDateTimeFormatter_Style with IsRelativeDateTimeFormatter_Style::{
  as_relative_date_time_formatter_style,
}

///|
pub impl @JavaIo.IsSerializable for RelativeDateTimeFormatter_Style with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_Style with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for RelativeDateTimeFormatter_Style with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_Style with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for RelativeDateTimeFormatter_Style with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_Style with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for RelativeDateTimeFormatter_Style with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_Style with @JavaLang.IsObject::{as_object}

///|
let f_relative_date_time_formatter_style__long : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Style", b"LONG", b"Landroid/icu/text/RelativeDateTimeFormatter$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Style#LONG>
pub fn RelativeDateTimeFormatter_Style::get_long() -> RelativeDateTimeFormatter_Style {
  match f_relative_date_time_formatter_style__long.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RelativeDateTimeFormatter_Style::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_style__narrow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Style", b"NARROW", b"Landroid/icu/text/RelativeDateTimeFormatter$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Style#NARROW>
pub fn RelativeDateTimeFormatter_Style::get_narrow() -> RelativeDateTimeFormatter_Style {
  match f_relative_date_time_formatter_style__narrow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RelativeDateTimeFormatter_Style::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_style__short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Style", b"SHORT", b"Landroid/icu/text/RelativeDateTimeFormatter$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Style#SHORT>
pub fn RelativeDateTimeFormatter_Style::get_short() -> RelativeDateTimeFormatter_Style {
  match f_relative_date_time_formatter_style__short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RelativeDateTimeFormatter_Style::from_jobject(obj)
  }
}

///|
let m_relative_date_time_formatter_style__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Style", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/RelativeDateTimeFormatter$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Style#valueOf(java.lang.String)>
pub fn RelativeDateTimeFormatter_Style::value_of(
  name : String,
) -> RelativeDateTimeFormatter_Style? {
  let args = m_relative_date_time_formatter_style__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_relative_date_time_formatter_style__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_relative_date_time_formatter_style__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter_Style::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter_style__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Style", b"values", b"()[Landroid/icu/text/RelativeDateTimeFormatter$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Style#values()>
pub fn RelativeDateTimeFormatter_Style::values() -> @JniRuntime.JObjectArray[
  RelativeDateTimeFormatter_Style,
]? {
  let value = m_relative_date_time_formatter_style__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RelativeDateTimeFormatter_Style::cast(
  obj : T,
) -> RelativeDateTimeFormatter_Style? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn RelativeDateTimeFormatter_Style::name(
  self : RelativeDateTimeFormatter_Style,
) -> String {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn RelativeDateTimeFormatter_Style::ordinal(
  self : RelativeDateTimeFormatter_Style,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn RelativeDateTimeFormatter_Style::to_string_(
  self : RelativeDateTimeFormatter_Style,
) -> String {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RelativeDateTimeFormatter_Style::equals(
  self : RelativeDateTimeFormatter_Style,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn RelativeDateTimeFormatter_Style::hash_code(
  self : RelativeDateTimeFormatter_Style,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn RelativeDateTimeFormatter_Style::clone(
  self : RelativeDateTimeFormatter_Style,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsRelativeDateTimeFormatter_Style] RelativeDateTimeFormatter_Style::compare_to(
  self : RelativeDateTimeFormatter_Style,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_relative_date_time_formatter_style())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn RelativeDateTimeFormatter_Style::declaring_class(
  self : RelativeDateTimeFormatter_Style,
) -> @JavaLang.Class[RelativeDateTimeFormatter_Style] {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn RelativeDateTimeFormatter_Style::finalize(
  self : RelativeDateTimeFormatter_Style,
) -> Unit {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

///|
/// signature: Ljava/lang/Enum<Landroidx/wear/watchface/complications/data/TimeFormatStyle;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatStyle>
/// java: androidx.wear.watchface.complications.data.TimeFormatStyle
pub struct TimeFormatStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeFormatStyle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeFormatStyle with fn from_jobject(obj) {
  TimeFormatStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeFormatStyle with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/TimeFormatStyle")
}

///|
pub impl Eq for TimeFormatStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeFormatStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeFormatStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeFormatStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeFormatStyle with Eq::{equal, not_equal}

///|
pub extend TimeFormatStyle with Hash::{hash_combine, hash}

///|
pub extend TimeFormatStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeFormatStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeFormatStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeFormatStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeFormatStyle {
  fn as_time_format_style(Self) -> TimeFormatStyle
}

///|
pub impl IsTimeFormatStyle for TimeFormatStyle with fn as_time_format_style(
  self,
) {
  self
}

///|
pub extend TimeFormatStyle with IsTimeFormatStyle::{as_time_format_style}

///|
pub impl @JavaIo.IsSerializable for TimeFormatStyle with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeFormatStyle with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for TimeFormatStyle with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TimeFormatStyle with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for TimeFormatStyle with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend TimeFormatStyle with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for TimeFormatStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeFormatStyle with @JavaLang.IsObject::{as_object}

///|
let f_time_format_style__default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/TimeFormatStyle", b"DEFAULT", b"Landroidx/wear/watchface/complications/data/TimeFormatStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatStyle#DEFAULT>
pub fn TimeFormatStyle::get_default() -> TimeFormatStyle {
  match f_time_format_style__default.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeFormatStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeFormatStyle::from_jobject(obj)
  }
}

///|
let f_time_format_style__lower_case : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/TimeFormatStyle", b"LOWER_CASE", b"Landroidx/wear/watchface/complications/data/TimeFormatStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatStyle#LOWER_CASE>
pub fn TimeFormatStyle::get_lower_case() -> TimeFormatStyle {
  match f_time_format_style__lower_case.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeFormatStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeFormatStyle::from_jobject(obj)
  }
}

///|
let f_time_format_style__upper_case : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/TimeFormatStyle", b"UPPER_CASE", b"Landroidx/wear/watchface/complications/data/TimeFormatStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatStyle#UPPER_CASE>
pub fn TimeFormatStyle::get_upper_case() -> TimeFormatStyle {
  match f_time_format_style__upper_case.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeFormatStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeFormatStyle::from_jobject(obj)
  }
}

///|
let m_time_format_style__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeFormatStyle", b"valueOf", b"(Ljava/lang/String;)Landroidx/wear/watchface/complications/data/TimeFormatStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatStyle#valueOf(java.lang.String)>
pub fn TimeFormatStyle::value_of(name : String) -> TimeFormatStyle? {
  let args = m_time_format_style__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_time_format_style__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_time_format_style__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeFormatStyle::from_jobject(obj))
  }
}

///|
let m_time_format_style__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeFormatStyle", b"values", b"()[Landroidx/wear/watchface/complications/data/TimeFormatStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeFormatStyle#values()>
pub fn TimeFormatStyle::values() -> @JniRuntime.JObjectArray[TimeFormatStyle]? {
  let value = m_time_format_style__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeFormatStyle::cast(
  obj : T,
) -> TimeFormatStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn TimeFormatStyle::name(self : TimeFormatStyle) -> String {
  let super_ : @JavaLang.Enum[TimeFormatStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn TimeFormatStyle::ordinal(self : TimeFormatStyle) -> Int32 {
  let super_ : @JavaLang.Enum[TimeFormatStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn TimeFormatStyle::to_string_(self : TimeFormatStyle) -> String {
  let super_ : @JavaLang.Enum[TimeFormatStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeFormatStyle::equals(
  self : TimeFormatStyle,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[TimeFormatStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn TimeFormatStyle::hash_code(self : TimeFormatStyle) -> Int32 {
  let super_ : @JavaLang.Enum[TimeFormatStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn TimeFormatStyle::clone(
  self : TimeFormatStyle,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[TimeFormatStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsTimeFormatStyle] TimeFormatStyle::compare_to(
  self : TimeFormatStyle,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeFormatStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_time_format_style())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn TimeFormatStyle::declaring_class(
  self : TimeFormatStyle,
) -> @JavaLang.Class[TimeFormatStyle] {
  let super_ : @JavaLang.Enum[TimeFormatStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn TimeFormatStyle::finalize(self : TimeFormatStyle) -> Unit {
  let super_ : @JavaLang.Enum[TimeFormatStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

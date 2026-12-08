///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/MeasureFormat$FormatWidth;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat.FormatWidth>
/// java: android.icu.text.MeasureFormat$FormatWidth
pub struct MeasureFormat_FormatWidth(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MeasureFormat_FormatWidth with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MeasureFormat_FormatWidth with fn from_jobject(
  obj,
) {
  MeasureFormat_FormatWidth(obj)
}

///|
pub impl @JniRuntime.JavaObject for MeasureFormat_FormatWidth with fn static_class_name() {
  Some(b"android/icu/text/MeasureFormat$FormatWidth")
}

///|
pub impl Eq for MeasureFormat_FormatWidth with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MeasureFormat_FormatWidth with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MeasureFormat_FormatWidth with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MeasureFormat_FormatWidth with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MeasureFormat_FormatWidth with Eq::{equal, not_equal}

///|
pub extend MeasureFormat_FormatWidth with Hash::{hash_combine, hash}

///|
pub extend MeasureFormat_FormatWidth with Show::{output, to_string}

///|
pub impl @debug.Debug for MeasureFormat_FormatWidth with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MeasureFormat_FormatWidth",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MeasureFormat_FormatWidth with @debug.Debug::{to_repr}

///|
pub(open) trait IsMeasureFormat_FormatWidth {
  fn as_measure_format_format_width(Self) -> MeasureFormat_FormatWidth
}

///|
pub impl IsMeasureFormat_FormatWidth for MeasureFormat_FormatWidth with fn as_measure_format_format_width(
  self,
) {
  self
}

///|
pub extend MeasureFormat_FormatWidth with IsMeasureFormat_FormatWidth::{
  as_measure_format_format_width,
}

///|
pub impl @JavaIo.IsSerializable for MeasureFormat_FormatWidth with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MeasureFormat_FormatWidth with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for MeasureFormat_FormatWidth with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend MeasureFormat_FormatWidth with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for MeasureFormat_FormatWidth with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend MeasureFormat_FormatWidth with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for MeasureFormat_FormatWidth with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MeasureFormat_FormatWidth with @JavaLang.IsObject::{as_object}

///|
let f_measure_format_format_width__narrow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MeasureFormat$FormatWidth", b"NARROW", b"Landroid/icu/text/MeasureFormat$FormatWidth;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat.FormatWidth#NARROW>
pub fn MeasureFormat_FormatWidth::get_narrow() -> MeasureFormat_FormatWidth {
  match f_measure_format_format_width__narrow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MeasureFormat_FormatWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MeasureFormat_FormatWidth::from_jobject(obj)
  }
}

///|
let f_measure_format_format_width__numeric : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MeasureFormat$FormatWidth", b"NUMERIC", b"Landroid/icu/text/MeasureFormat$FormatWidth;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat.FormatWidth#NUMERIC>
pub fn MeasureFormat_FormatWidth::get_numeric() -> MeasureFormat_FormatWidth {
  match f_measure_format_format_width__numeric.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MeasureFormat_FormatWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MeasureFormat_FormatWidth::from_jobject(obj)
  }
}

///|
let f_measure_format_format_width__short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MeasureFormat$FormatWidth", b"SHORT", b"Landroid/icu/text/MeasureFormat$FormatWidth;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat.FormatWidth#SHORT>
pub fn MeasureFormat_FormatWidth::get_short() -> MeasureFormat_FormatWidth {
  match f_measure_format_format_width__short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MeasureFormat_FormatWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MeasureFormat_FormatWidth::from_jobject(obj)
  }
}

///|
let f_measure_format_format_width__wide : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/MeasureFormat$FormatWidth", b"WIDE", b"Landroid/icu/text/MeasureFormat$FormatWidth;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat.FormatWidth#WIDE>
pub fn MeasureFormat_FormatWidth::get_wide() -> MeasureFormat_FormatWidth {
  match f_measure_format_format_width__wide.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MeasureFormat_FormatWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MeasureFormat_FormatWidth::from_jobject(obj)
  }
}

///|
let m_measure_format_format_width__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat$FormatWidth", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/MeasureFormat$FormatWidth;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat.FormatWidth#valueOf(java.lang.String)>
pub fn MeasureFormat_FormatWidth::value_of(
  name : String,
) -> MeasureFormat_FormatWidth? {
  let args = m_measure_format_format_width__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_measure_format_format_width__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_measure_format_format_width__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(MeasureFormat_FormatWidth::from_jobject(obj))
  }
}

///|
let m_measure_format_format_width__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat$FormatWidth", b"values", b"()[Landroid/icu/text/MeasureFormat$FormatWidth;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat.FormatWidth#values()>
pub fn MeasureFormat_FormatWidth::values() -> @JniRuntime.JObjectArray[
  MeasureFormat_FormatWidth,
]? {
  let value = m_measure_format_format_width__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MeasureFormat_FormatWidth::cast(
  obj : T,
) -> MeasureFormat_FormatWidth? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn MeasureFormat_FormatWidth::name(
  self : MeasureFormat_FormatWidth,
) -> String {
  let super_ : @JavaLang.Enum[MeasureFormat_FormatWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn MeasureFormat_FormatWidth::ordinal(
  self : MeasureFormat_FormatWidth,
) -> Int32 {
  let super_ : @JavaLang.Enum[MeasureFormat_FormatWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn MeasureFormat_FormatWidth::to_string_(
  self : MeasureFormat_FormatWidth,
) -> String {
  let super_ : @JavaLang.Enum[MeasureFormat_FormatWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MeasureFormat_FormatWidth::equals(
  self : MeasureFormat_FormatWidth,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[MeasureFormat_FormatWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn MeasureFormat_FormatWidth::hash_code(
  self : MeasureFormat_FormatWidth,
) -> Int32 {
  let super_ : @JavaLang.Enum[MeasureFormat_FormatWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn MeasureFormat_FormatWidth::clone(
  self : MeasureFormat_FormatWidth,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[MeasureFormat_FormatWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsMeasureFormat_FormatWidth] MeasureFormat_FormatWidth::compare_to(
  self : MeasureFormat_FormatWidth,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[MeasureFormat_FormatWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_measure_format_format_width())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn MeasureFormat_FormatWidth::declaring_class(
  self : MeasureFormat_FormatWidth,
) -> @JavaLang.Class[MeasureFormat_FormatWidth] {
  let super_ : @JavaLang.Enum[MeasureFormat_FormatWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn MeasureFormat_FormatWidth::finalize(
  self : MeasureFormat_FormatWidth,
) -> Unit {
  let super_ : @JavaLang.Enum[MeasureFormat_FormatWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/TimeZoneFormat$Style;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style>
/// java: android.icu.text.TimeZoneFormat$Style
pub struct TimeZoneFormat_Style(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_Style with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_Style with fn from_jobject(
  obj,
) {
  TimeZoneFormat_Style(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_Style with fn static_class_name() {
  Some(b"android/icu/text/TimeZoneFormat$Style")
}

///|
pub impl Eq for TimeZoneFormat_Style with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeZoneFormat_Style with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeZoneFormat_Style with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeZoneFormat_Style with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeZoneFormat_Style with Eq::{equal, not_equal}

///|
pub extend TimeZoneFormat_Style with Hash::{hash_combine, hash}

///|
pub extend TimeZoneFormat_Style with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeZoneFormat_Style with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeZoneFormat_Style",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeZoneFormat_Style with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeZoneFormat_Style {
  fn as_time_zone_format_style(Self) -> TimeZoneFormat_Style
}

///|
pub impl IsTimeZoneFormat_Style for TimeZoneFormat_Style with fn as_time_zone_format_style(
  self,
) {
  self
}

///|
pub extend TimeZoneFormat_Style with IsTimeZoneFormat_Style::{
  as_time_zone_format_style,
}

///|
pub impl @JavaIo.IsSerializable for TimeZoneFormat_Style with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_Style with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for TimeZoneFormat_Style with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_Style with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for TimeZoneFormat_Style with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_Style with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for TimeZoneFormat_Style with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_Style with @JavaLang.IsObject::{as_object}

///|
let f_time_zone_format_style__exemplar_location : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"EXEMPLAR_LOCATION", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#EXEMPLAR_LOCATION>
pub fn TimeZoneFormat_Style::get_exemplar_location() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__exemplar_location.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__generic_location : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"GENERIC_LOCATION", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#GENERIC_LOCATION>
pub fn TimeZoneFormat_Style::get_generic_location() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__generic_location.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__generic_long : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"GENERIC_LONG", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#GENERIC_LONG>
pub fn TimeZoneFormat_Style::get_generic_long() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__generic_long.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__generic_short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"GENERIC_SHORT", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#GENERIC_SHORT>
pub fn TimeZoneFormat_Style::get_generic_short() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__generic_short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__iso_basic_fixed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ISO_BASIC_FIXED", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ISO_BASIC_FIXED>
pub fn TimeZoneFormat_Style::get_iso_basic_fixed() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__iso_basic_fixed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__iso_basic_full : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ISO_BASIC_FULL", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ISO_BASIC_FULL>
pub fn TimeZoneFormat_Style::get_iso_basic_full() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__iso_basic_full.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__iso_basic_local_fixed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ISO_BASIC_LOCAL_FIXED", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ISO_BASIC_LOCAL_FIXED>
pub fn TimeZoneFormat_Style::get_iso_basic_local_fixed() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__iso_basic_local_fixed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__iso_basic_local_full : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ISO_BASIC_LOCAL_FULL", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ISO_BASIC_LOCAL_FULL>
pub fn TimeZoneFormat_Style::get_iso_basic_local_full() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__iso_basic_local_full.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__iso_basic_local_short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ISO_BASIC_LOCAL_SHORT", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ISO_BASIC_LOCAL_SHORT>
pub fn TimeZoneFormat_Style::get_iso_basic_local_short() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__iso_basic_local_short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__iso_basic_short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ISO_BASIC_SHORT", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ISO_BASIC_SHORT>
pub fn TimeZoneFormat_Style::get_iso_basic_short() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__iso_basic_short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__iso_extended_fixed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ISO_EXTENDED_FIXED", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ISO_EXTENDED_FIXED>
pub fn TimeZoneFormat_Style::get_iso_extended_fixed() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__iso_extended_fixed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__iso_extended_full : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ISO_EXTENDED_FULL", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ISO_EXTENDED_FULL>
pub fn TimeZoneFormat_Style::get_iso_extended_full() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__iso_extended_full.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__iso_extended_local_fixed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ISO_EXTENDED_LOCAL_FIXED", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ISO_EXTENDED_LOCAL_FIXED>
pub fn TimeZoneFormat_Style::get_iso_extended_local_fixed() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__iso_extended_local_fixed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__iso_extended_local_full : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ISO_EXTENDED_LOCAL_FULL", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ISO_EXTENDED_LOCAL_FULL>
pub fn TimeZoneFormat_Style::get_iso_extended_local_full() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__iso_extended_local_full.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__localized_gmt : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"LOCALIZED_GMT", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#LOCALIZED_GMT>
pub fn TimeZoneFormat_Style::get_localized_gmt() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__localized_gmt.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__localized_gmt_short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"LOCALIZED_GMT_SHORT", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#LOCALIZED_GMT_SHORT>
pub fn TimeZoneFormat_Style::get_localized_gmt_short() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__localized_gmt_short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__specific_long : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"SPECIFIC_LONG", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#SPECIFIC_LONG>
pub fn TimeZoneFormat_Style::get_specific_long() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__specific_long.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__specific_short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"SPECIFIC_SHORT", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#SPECIFIC_SHORT>
pub fn TimeZoneFormat_Style::get_specific_short() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__specific_short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__zone_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ZONE_ID", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ZONE_ID>
pub fn TimeZoneFormat_Style::get_zone_id() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__zone_id.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let f_time_zone_format_style__zone_id_short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"ZONE_ID_SHORT", b"Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#ZONE_ID_SHORT>
pub fn TimeZoneFormat_Style::get_zone_id_short() -> TimeZoneFormat_Style {
  match f_time_zone_format_style__zone_id_short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_Style::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_Style::from_jobject(obj)
  }
}

///|
let m_time_zone_format_style__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#valueOf(java.lang.String)>
pub fn TimeZoneFormat_Style::value_of(name : String) -> TimeZoneFormat_Style? {
  let args = m_time_zone_format_style__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_time_zone_format_style__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_time_zone_format_style__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat_Style::from_jobject(obj))
  }
}

///|
let m_time_zone_format_style__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat$Style", b"values", b"()[Landroid/icu/text/TimeZoneFormat$Style;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.Style#values()>
pub fn TimeZoneFormat_Style::values() -> @JniRuntime.JObjectArray[
  TimeZoneFormat_Style,
]? {
  let value = m_time_zone_format_style__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeZoneFormat_Style::cast(
  obj : T,
) -> TimeZoneFormat_Style? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn TimeZoneFormat_Style::name(self : TimeZoneFormat_Style) -> String {
  let super_ : @JavaLang.Enum[TimeZoneFormat_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn TimeZoneFormat_Style::ordinal(self : TimeZoneFormat_Style) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn TimeZoneFormat_Style::to_string_(self : TimeZoneFormat_Style) -> String {
  let super_ : @JavaLang.Enum[TimeZoneFormat_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeZoneFormat_Style::equals(
  self : TimeZoneFormat_Style,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[TimeZoneFormat_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn TimeZoneFormat_Style::hash_code(self : TimeZoneFormat_Style) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn TimeZoneFormat_Style::clone(
  self : TimeZoneFormat_Style,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[TimeZoneFormat_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsTimeZoneFormat_Style] TimeZoneFormat_Style::compare_to(
  self : TimeZoneFormat_Style,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_time_zone_format_style())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn TimeZoneFormat_Style::declaring_class(
  self : TimeZoneFormat_Style,
) -> @JavaLang.Class[TimeZoneFormat_Style] {
  let super_ : @JavaLang.Enum[TimeZoneFormat_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn TimeZoneFormat_Style::finalize(self : TimeZoneFormat_Style) -> Unit {
  let super_ : @JavaLang.Enum[TimeZoneFormat_Style] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

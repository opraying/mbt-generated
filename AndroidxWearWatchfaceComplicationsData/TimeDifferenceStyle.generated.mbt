///|
/// signature: Ljava/lang/Enum<Landroidx/wear/watchface/complications/data/TimeDifferenceStyle;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceStyle>
/// java: androidx.wear.watchface.complications.data.TimeDifferenceStyle
pub struct TimeDifferenceStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeDifferenceStyle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeDifferenceStyle with fn from_jobject(
  obj,
) {
  TimeDifferenceStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeDifferenceStyle with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/TimeDifferenceStyle")
}

///|
pub impl Eq for TimeDifferenceStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeDifferenceStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeDifferenceStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeDifferenceStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeDifferenceStyle with Eq::{equal, not_equal}

///|
pub extend TimeDifferenceStyle with Hash::{hash_combine, hash}

///|
pub extend TimeDifferenceStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeDifferenceStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeDifferenceStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeDifferenceStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeDifferenceStyle {
  fn as_time_difference_style(Self) -> TimeDifferenceStyle
}

///|
pub impl IsTimeDifferenceStyle for TimeDifferenceStyle with fn as_time_difference_style(
  self,
) {
  self
}

///|
pub extend TimeDifferenceStyle with IsTimeDifferenceStyle::{
  as_time_difference_style,
}

///|
pub impl @JavaIo.IsSerializable for TimeDifferenceStyle with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeDifferenceStyle with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for TimeDifferenceStyle with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TimeDifferenceStyle with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for TimeDifferenceStyle with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend TimeDifferenceStyle with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for TimeDifferenceStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeDifferenceStyle with @JavaLang.IsObject::{as_object}

///|
let f_time_difference_style__short_dual_unit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceStyle", b"SHORT_DUAL_UNIT",
  b"Landroidx/wear/watchface/complications/data/TimeDifferenceStyle;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceStyle#SHORT_DUAL_UNIT>
pub fn TimeDifferenceStyle::get_short_dual_unit() -> TimeDifferenceStyle {
  match f_time_difference_style__short_dual_unit.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeDifferenceStyle::from_jobject(obj)
  }
}

///|
let f_time_difference_style__short_single_unit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceStyle", b"SHORT_SINGLE_UNIT",
  b"Landroidx/wear/watchface/complications/data/TimeDifferenceStyle;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceStyle#SHORT_SINGLE_UNIT>
pub fn TimeDifferenceStyle::get_short_single_unit() -> TimeDifferenceStyle {
  match f_time_difference_style__short_single_unit.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeDifferenceStyle::from_jobject(obj)
  }
}

///|
let f_time_difference_style__short_words_single_unit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceStyle", b"SHORT_WORDS_SINGLE_UNIT",
  b"Landroidx/wear/watchface/complications/data/TimeDifferenceStyle;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceStyle#SHORT_WORDS_SINGLE_UNIT>
pub fn TimeDifferenceStyle::get_short_words_single_unit() -> TimeDifferenceStyle {
  match f_time_difference_style__short_words_single_unit.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeDifferenceStyle::from_jobject(obj)
  }
}

///|
let f_time_difference_style__stopwatch : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceStyle", b"STOPWATCH",
  b"Landroidx/wear/watchface/complications/data/TimeDifferenceStyle;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceStyle#STOPWATCH>
pub fn TimeDifferenceStyle::get_stopwatch() -> TimeDifferenceStyle {
  match f_time_difference_style__stopwatch.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeDifferenceStyle::from_jobject(obj)
  }
}

///|
let f_time_difference_style__words_single_unit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceStyle", b"WORDS_SINGLE_UNIT",
  b"Landroidx/wear/watchface/complications/data/TimeDifferenceStyle;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceStyle#WORDS_SINGLE_UNIT>
pub fn TimeDifferenceStyle::get_words_single_unit() -> TimeDifferenceStyle {
  match f_time_difference_style__words_single_unit.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeDifferenceStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeDifferenceStyle::from_jobject(obj)
  }
}

///|
let m_time_difference_style__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceStyle", b"valueOf",
  b"(Ljava/lang/String;)Landroidx/wear/watchface/complications/data/TimeDifferenceStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceStyle#valueOf(java.lang.String)>
pub fn TimeDifferenceStyle::value_of(name : String) -> TimeDifferenceStyle? {
  let args = m_time_difference_style__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_time_difference_style__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_time_difference_style__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeDifferenceStyle::from_jobject(obj))
  }
}

///|
let m_time_difference_style__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/TimeDifferenceStyle", b"values", b"()[Landroidx/wear/watchface/complications/data/TimeDifferenceStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/TimeDifferenceStyle#values()>
pub fn TimeDifferenceStyle::values() -> @JniRuntime.JObjectArray[
  TimeDifferenceStyle,
]? {
  let value = m_time_difference_style__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeDifferenceStyle::cast(
  obj : T,
) -> TimeDifferenceStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn TimeDifferenceStyle::name(self : TimeDifferenceStyle) -> String {
  let super_ : @JavaLang.Enum[TimeDifferenceStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn TimeDifferenceStyle::ordinal(self : TimeDifferenceStyle) -> Int32 {
  let super_ : @JavaLang.Enum[TimeDifferenceStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn TimeDifferenceStyle::to_string_(self : TimeDifferenceStyle) -> String {
  let super_ : @JavaLang.Enum[TimeDifferenceStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeDifferenceStyle::equals(
  self : TimeDifferenceStyle,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[TimeDifferenceStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn TimeDifferenceStyle::hash_code(self : TimeDifferenceStyle) -> Int32 {
  let super_ : @JavaLang.Enum[TimeDifferenceStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn TimeDifferenceStyle::clone(
  self : TimeDifferenceStyle,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[TimeDifferenceStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsTimeDifferenceStyle] TimeDifferenceStyle::compare_to(
  self : TimeDifferenceStyle,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeDifferenceStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_time_difference_style())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn TimeDifferenceStyle::declaring_class(
  self : TimeDifferenceStyle,
) -> @JavaLang.Class[TimeDifferenceStyle] {
  let super_ : @JavaLang.Enum[TimeDifferenceStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn TimeDifferenceStyle::finalize(self : TimeDifferenceStyle) -> Unit {
  let super_ : @JavaLang.Enum[TimeDifferenceStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

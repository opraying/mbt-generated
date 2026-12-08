///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/RelativeDateTimeFormatter$Direction;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Direction>
/// java: android.icu.text.RelativeDateTimeFormatter$Direction
pub struct RelativeDateTimeFormatter_Direction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_Direction with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_Direction with fn from_jobject(
  obj,
) {
  RelativeDateTimeFormatter_Direction(obj)
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_Direction with fn static_class_name() {
  Some(b"android/icu/text/RelativeDateTimeFormatter$Direction")
}

///|
pub impl Eq for RelativeDateTimeFormatter_Direction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RelativeDateTimeFormatter_Direction with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RelativeDateTimeFormatter_Direction with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RelativeDateTimeFormatter_Direction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RelativeDateTimeFormatter_Direction with Eq::{equal, not_equal}

///|
pub extend RelativeDateTimeFormatter_Direction with Hash::{hash_combine, hash}

///|
pub extend RelativeDateTimeFormatter_Direction with Show::{output, to_string}

///|
pub impl @debug.Debug for RelativeDateTimeFormatter_Direction with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RelativeDateTimeFormatter_Direction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RelativeDateTimeFormatter_Direction with @debug.Debug::{to_repr}

///|
pub(open) trait IsRelativeDateTimeFormatter_Direction {
  fn as_relative_date_time_formatter_direction(Self) -> RelativeDateTimeFormatter_Direction
}

///|
pub impl IsRelativeDateTimeFormatter_Direction for RelativeDateTimeFormatter_Direction with fn as_relative_date_time_formatter_direction(
  self,
) {
  self
}

///|
pub extend RelativeDateTimeFormatter_Direction with IsRelativeDateTimeFormatter_Direction::{
  as_relative_date_time_formatter_direction,
}

///|
pub impl @JavaIo.IsSerializable for RelativeDateTimeFormatter_Direction with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_Direction with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for RelativeDateTimeFormatter_Direction with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_Direction with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for RelativeDateTimeFormatter_Direction with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_Direction with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for RelativeDateTimeFormatter_Direction with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_Direction with @JavaLang.IsObject::{
  as_object,
}

///|
let f_relative_date_time_formatter_direction__last : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Direction", b"LAST", b"Landroid/icu/text/RelativeDateTimeFormatter$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Direction#LAST>
pub fn RelativeDateTimeFormatter_Direction::get_last() -> RelativeDateTimeFormatter_Direction {
  match f_relative_date_time_formatter_direction__last.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_Direction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_Direction::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_direction__last_2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Direction", b"LAST_2", b"Landroid/icu/text/RelativeDateTimeFormatter$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Direction#LAST_2>
pub fn RelativeDateTimeFormatter_Direction::get_last_2() -> RelativeDateTimeFormatter_Direction {
  match f_relative_date_time_formatter_direction__last_2.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_Direction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_Direction::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_direction__next : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Direction", b"NEXT", b"Landroid/icu/text/RelativeDateTimeFormatter$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Direction#NEXT>
pub fn RelativeDateTimeFormatter_Direction::get_next() -> RelativeDateTimeFormatter_Direction {
  match f_relative_date_time_formatter_direction__next.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_Direction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_Direction::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_direction__next_2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Direction", b"NEXT_2", b"Landroid/icu/text/RelativeDateTimeFormatter$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Direction#NEXT_2>
pub fn RelativeDateTimeFormatter_Direction::get_next_2() -> RelativeDateTimeFormatter_Direction {
  match f_relative_date_time_formatter_direction__next_2.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_Direction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_Direction::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_direction__plain : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Direction", b"PLAIN", b"Landroid/icu/text/RelativeDateTimeFormatter$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Direction#PLAIN>
pub fn RelativeDateTimeFormatter_Direction::get_plain() -> RelativeDateTimeFormatter_Direction {
  match f_relative_date_time_formatter_direction__plain.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_Direction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_Direction::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_direction__this : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Direction", b"THIS", b"Landroid/icu/text/RelativeDateTimeFormatter$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Direction#THIS>
pub fn RelativeDateTimeFormatter_Direction::get_this() -> RelativeDateTimeFormatter_Direction {
  match f_relative_date_time_formatter_direction__this.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_Direction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_Direction::from_jobject(obj)
  }
}

///|
let m_relative_date_time_formatter_direction__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Direction", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/RelativeDateTimeFormatter$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Direction#valueOf(java.lang.String)>
pub fn RelativeDateTimeFormatter_Direction::value_of(
  name : String,
) -> RelativeDateTimeFormatter_Direction? {
  let args = m_relative_date_time_formatter_direction__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_relative_date_time_formatter_direction__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_relative_date_time_formatter_direction__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter_Direction::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter_direction__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$Direction", b"values", b"()[Landroid/icu/text/RelativeDateTimeFormatter$Direction;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.Direction#values()>
pub fn RelativeDateTimeFormatter_Direction::values() -> @JniRuntime.JObjectArray[
  RelativeDateTimeFormatter_Direction,
]? {
  let value = m_relative_date_time_formatter_direction__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RelativeDateTimeFormatter_Direction::cast(
  obj : T,
) -> RelativeDateTimeFormatter_Direction? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn RelativeDateTimeFormatter_Direction::name(
  self : RelativeDateTimeFormatter_Direction,
) -> String {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn RelativeDateTimeFormatter_Direction::ordinal(
  self : RelativeDateTimeFormatter_Direction,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn RelativeDateTimeFormatter_Direction::to_string_(
  self : RelativeDateTimeFormatter_Direction,
) -> String {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RelativeDateTimeFormatter_Direction::equals(
  self : RelativeDateTimeFormatter_Direction,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn RelativeDateTimeFormatter_Direction::hash_code(
  self : RelativeDateTimeFormatter_Direction,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn RelativeDateTimeFormatter_Direction::clone(
  self : RelativeDateTimeFormatter_Direction,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsRelativeDateTimeFormatter_Direction] RelativeDateTimeFormatter_Direction::compare_to(
  self : RelativeDateTimeFormatter_Direction,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_relative_date_time_formatter_direction())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn RelativeDateTimeFormatter_Direction::declaring_class(
  self : RelativeDateTimeFormatter_Direction,
) -> @JavaLang.Class[RelativeDateTimeFormatter_Direction] {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn RelativeDateTimeFormatter_Direction::finalize(
  self : RelativeDateTimeFormatter_Direction,
) -> Unit {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_Direction] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeUnit>
/// java: android.icu.text.RelativeDateTimeFormatter$RelativeUnit
pub struct RelativeDateTimeFormatter_RelativeUnit(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_RelativeUnit with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_RelativeUnit with fn from_jobject(
  obj,
) {
  RelativeDateTimeFormatter_RelativeUnit(obj)
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_RelativeUnit with fn static_class_name() {
  Some(b"android/icu/text/RelativeDateTimeFormatter$RelativeUnit")
}

///|
pub impl Eq for RelativeDateTimeFormatter_RelativeUnit with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RelativeDateTimeFormatter_RelativeUnit with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RelativeDateTimeFormatter_RelativeUnit with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RelativeDateTimeFormatter_RelativeUnit with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RelativeDateTimeFormatter_RelativeUnit with Eq::{equal, not_equal}

///|
pub extend RelativeDateTimeFormatter_RelativeUnit with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RelativeDateTimeFormatter_RelativeUnit with Show::{output, to_string}

///|
pub impl @debug.Debug for RelativeDateTimeFormatter_RelativeUnit with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RelativeDateTimeFormatter_RelativeUnit",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RelativeDateTimeFormatter_RelativeUnit with @debug.Debug::{to_repr}

///|
pub(open) trait IsRelativeDateTimeFormatter_RelativeUnit {
  fn as_relative_date_time_formatter_relative_unit(Self) -> RelativeDateTimeFormatter_RelativeUnit
}

///|
pub impl IsRelativeDateTimeFormatter_RelativeUnit for RelativeDateTimeFormatter_RelativeUnit with fn as_relative_date_time_formatter_relative_unit(
  self,
) {
  self
}

///|
pub extend RelativeDateTimeFormatter_RelativeUnit with IsRelativeDateTimeFormatter_RelativeUnit::{
  as_relative_date_time_formatter_relative_unit,
}

///|
pub impl @JavaIo.IsSerializable for RelativeDateTimeFormatter_RelativeUnit with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_RelativeUnit with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for RelativeDateTimeFormatter_RelativeUnit with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_RelativeUnit with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for RelativeDateTimeFormatter_RelativeUnit with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_RelativeUnit with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for RelativeDateTimeFormatter_RelativeUnit with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_RelativeUnit with @JavaLang.IsObject::{
  as_object,
}

///|
let f_relative_date_time_formatter_relative_unit__days : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeUnit", b"DAYS", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeUnit#DAYS>
pub fn RelativeDateTimeFormatter_RelativeUnit::get_days() -> RelativeDateTimeFormatter_RelativeUnit {
  match f_relative_date_time_formatter_relative_unit__days.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_RelativeUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_relative_unit__hours : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeUnit", b"HOURS", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeUnit#HOURS>
pub fn RelativeDateTimeFormatter_RelativeUnit::get_hours() -> RelativeDateTimeFormatter_RelativeUnit {
  match f_relative_date_time_formatter_relative_unit__hours.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_RelativeUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_relative_unit__minutes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeUnit", b"MINUTES", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeUnit#MINUTES>
pub fn RelativeDateTimeFormatter_RelativeUnit::get_minutes() -> RelativeDateTimeFormatter_RelativeUnit {
  match f_relative_date_time_formatter_relative_unit__minutes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_RelativeUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_relative_unit__months : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeUnit", b"MONTHS", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeUnit#MONTHS>
pub fn RelativeDateTimeFormatter_RelativeUnit::get_months() -> RelativeDateTimeFormatter_RelativeUnit {
  match f_relative_date_time_formatter_relative_unit__months.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_RelativeUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_relative_unit__seconds : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeUnit", b"SECONDS", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeUnit#SECONDS>
pub fn RelativeDateTimeFormatter_RelativeUnit::get_seconds() -> RelativeDateTimeFormatter_RelativeUnit {
  match f_relative_date_time_formatter_relative_unit__seconds.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_RelativeUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_relative_unit__weeks : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeUnit", b"WEEKS", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeUnit#WEEKS>
pub fn RelativeDateTimeFormatter_RelativeUnit::get_weeks() -> RelativeDateTimeFormatter_RelativeUnit {
  match f_relative_date_time_formatter_relative_unit__weeks.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_RelativeUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_relative_unit__years : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeUnit", b"YEARS", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeUnit#YEARS>
pub fn RelativeDateTimeFormatter_RelativeUnit::get_years() -> RelativeDateTimeFormatter_RelativeUnit {
  match f_relative_date_time_formatter_relative_unit__years.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_RelativeUnit::from_jobject(obj)
  }
}

///|
let m_relative_date_time_formatter_relative_unit__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeUnit", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeUnit#valueOf(java.lang.String)>
pub fn RelativeDateTimeFormatter_RelativeUnit::value_of(
  name : String,
) -> RelativeDateTimeFormatter_RelativeUnit? {
  let args = m_relative_date_time_formatter_relative_unit__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_relative_date_time_formatter_relative_unit__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_relative_date_time_formatter_relative_unit__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter_RelativeUnit::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter_relative_unit__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeUnit", b"values", b"()[Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeUnit#values()>
pub fn RelativeDateTimeFormatter_RelativeUnit::values() -> @JniRuntime.JObjectArray[
  RelativeDateTimeFormatter_RelativeUnit,
]? {
  let value = m_relative_date_time_formatter_relative_unit__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RelativeDateTimeFormatter_RelativeUnit::cast(
  obj : T,
) -> RelativeDateTimeFormatter_RelativeUnit? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn RelativeDateTimeFormatter_RelativeUnit::name(
  self : RelativeDateTimeFormatter_RelativeUnit,
) -> String {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn RelativeDateTimeFormatter_RelativeUnit::ordinal(
  self : RelativeDateTimeFormatter_RelativeUnit,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn RelativeDateTimeFormatter_RelativeUnit::to_string_(
  self : RelativeDateTimeFormatter_RelativeUnit,
) -> String {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RelativeDateTimeFormatter_RelativeUnit::equals(
  self : RelativeDateTimeFormatter_RelativeUnit,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn RelativeDateTimeFormatter_RelativeUnit::hash_code(
  self : RelativeDateTimeFormatter_RelativeUnit,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn RelativeDateTimeFormatter_RelativeUnit::clone(
  self : RelativeDateTimeFormatter_RelativeUnit,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsRelativeDateTimeFormatter_RelativeUnit] RelativeDateTimeFormatter_RelativeUnit::compare_to(
  self : RelativeDateTimeFormatter_RelativeUnit,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_relative_date_time_formatter_relative_unit())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn RelativeDateTimeFormatter_RelativeUnit::declaring_class(
  self : RelativeDateTimeFormatter_RelativeUnit,
) -> @JavaLang.Class[RelativeDateTimeFormatter_RelativeUnit] {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn RelativeDateTimeFormatter_RelativeUnit::finalize(
  self : RelativeDateTimeFormatter_RelativeUnit,
) -> Unit {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

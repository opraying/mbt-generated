///|
/// signature: Ljava/lang/Enum<Landroid/icu/number/NumberRangeFormatter$RangeCollapse;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeCollapse>
/// java: android.icu.number.NumberRangeFormatter$RangeCollapse
pub struct NumberRangeFormatter_RangeCollapse(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter_RangeCollapse with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter_RangeCollapse with fn from_jobject(
  obj,
) {
  NumberRangeFormatter_RangeCollapse(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter_RangeCollapse with fn static_class_name() {
  Some(b"android/icu/number/NumberRangeFormatter$RangeCollapse")
}

///|
pub impl Eq for NumberRangeFormatter_RangeCollapse with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberRangeFormatter_RangeCollapse with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberRangeFormatter_RangeCollapse with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberRangeFormatter_RangeCollapse with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberRangeFormatter_RangeCollapse with Eq::{equal, not_equal}

///|
pub extend NumberRangeFormatter_RangeCollapse with Hash::{hash_combine, hash}

///|
pub extend NumberRangeFormatter_RangeCollapse with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberRangeFormatter_RangeCollapse with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NumberRangeFormatter_RangeCollapse",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberRangeFormatter_RangeCollapse with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberRangeFormatter_RangeCollapse {
  fn as_number_range_formatter_range_collapse(Self) -> NumberRangeFormatter_RangeCollapse
}

///|
pub impl IsNumberRangeFormatter_RangeCollapse for NumberRangeFormatter_RangeCollapse with fn as_number_range_formatter_range_collapse(
  self,
) {
  self
}

///|
pub extend NumberRangeFormatter_RangeCollapse with IsNumberRangeFormatter_RangeCollapse::{
  as_number_range_formatter_range_collapse,
}

///|
pub impl @JavaIo.IsSerializable for NumberRangeFormatter_RangeCollapse with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeCollapse with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for NumberRangeFormatter_RangeCollapse with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeCollapse with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for NumberRangeFormatter_RangeCollapse with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeCollapse with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for NumberRangeFormatter_RangeCollapse with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeCollapse with @JavaLang.IsObject::{
  as_object,
}

///|
let f_number_range_formatter_range_collapse__all : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeCollapse", b"ALL", b"Landroid/icu/number/NumberRangeFormatter$RangeCollapse;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeCollapse#ALL>
pub fn NumberRangeFormatter_RangeCollapse::get_all() -> NumberRangeFormatter_RangeCollapse raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_range_formatter_range_collapse__all.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeCollapse::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeCollapse::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeCollapse::all_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_range_formatter_range_collapse__auto : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeCollapse", b"AUTO", b"Landroid/icu/number/NumberRangeFormatter$RangeCollapse;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeCollapse#AUTO>
pub fn NumberRangeFormatter_RangeCollapse::get_auto() -> NumberRangeFormatter_RangeCollapse raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_range_formatter_range_collapse__auto.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeCollapse::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeCollapse::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeCollapse::auto_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_range_formatter_range_collapse__none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeCollapse", b"NONE", b"Landroid/icu/number/NumberRangeFormatter$RangeCollapse;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeCollapse#NONE>
pub fn NumberRangeFormatter_RangeCollapse::get_none() -> NumberRangeFormatter_RangeCollapse raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_range_formatter_range_collapse__none.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeCollapse::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeCollapse::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeCollapse::none_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_range_formatter_range_collapse__unit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeCollapse", b"UNIT", b"Landroid/icu/number/NumberRangeFormatter$RangeCollapse;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeCollapse#UNIT>
pub fn NumberRangeFormatter_RangeCollapse::get_unit() -> NumberRangeFormatter_RangeCollapse raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_range_formatter_range_collapse__unit.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeCollapse::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeCollapse::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeCollapse::unit_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_range_collapse__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeCollapse", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/number/NumberRangeFormatter$RangeCollapse;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeCollapse#valueOf(java.lang.String)>
pub fn NumberRangeFormatter_RangeCollapse::value_of(
  name : String,
) -> NumberRangeFormatter_RangeCollapse? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_number_range_formatter_range_collapse__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_number_range_formatter_range_collapse__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_number_range_formatter_range_collapse__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(NumberRangeFormatter_RangeCollapse::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatter_RangeCollapse::value_of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_range_collapse__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeCollapse", b"values", b"()[Landroid/icu/number/NumberRangeFormatter$RangeCollapse;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeCollapse#values()>
pub fn NumberRangeFormatter_RangeCollapse::values() -> @JniRuntime.JObjectArray[
  NumberRangeFormatter_RangeCollapse,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter_range_collapse__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatter_RangeCollapse::values_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberRangeFormatter_RangeCollapse::cast(
  obj : T,
) -> NumberRangeFormatter_RangeCollapse? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NumberRangeFormatter_RangeCollapse::name(
  self : NumberRangeFormatter_RangeCollapse,
) -> String {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeCollapse] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NumberRangeFormatter_RangeCollapse::ordinal(
  self : NumberRangeFormatter_RangeCollapse,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeCollapse] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NumberRangeFormatter_RangeCollapse::to_string_(
  self : NumberRangeFormatter_RangeCollapse,
) -> String {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeCollapse] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NumberRangeFormatter_RangeCollapse::equals(
  self : NumberRangeFormatter_RangeCollapse,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeCollapse] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NumberRangeFormatter_RangeCollapse::hash_code(
  self : NumberRangeFormatter_RangeCollapse,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeCollapse] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NumberRangeFormatter_RangeCollapse::clone(
  self : NumberRangeFormatter_RangeCollapse,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeCollapse] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNumberRangeFormatter_RangeCollapse] NumberRangeFormatter_RangeCollapse::compare_to(
  self : NumberRangeFormatter_RangeCollapse,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeCollapse] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_number_range_formatter_range_collapse())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NumberRangeFormatter_RangeCollapse::declaring_class(
  self : NumberRangeFormatter_RangeCollapse,
) -> @JavaLang.Class[NumberRangeFormatter_RangeCollapse] {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeCollapse] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NumberRangeFormatter_RangeCollapse::finalize(
  self : NumberRangeFormatter_RangeCollapse,
) -> Unit {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeCollapse] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

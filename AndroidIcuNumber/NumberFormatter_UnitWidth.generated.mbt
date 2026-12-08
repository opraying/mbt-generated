///|
/// signature: Ljava/lang/Enum<Landroid/icu/number/NumberFormatter$UnitWidth;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.UnitWidth>
/// java: android.icu.number.NumberFormatter$UnitWidth
pub struct NumberFormatter_UnitWidth(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_UnitWidth with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_UnitWidth with fn from_jobject(
  obj,
) {
  NumberFormatter_UnitWidth(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_UnitWidth with fn static_class_name() {
  Some(b"android/icu/number/NumberFormatter$UnitWidth")
}

///|
pub impl Eq for NumberFormatter_UnitWidth with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberFormatter_UnitWidth with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberFormatter_UnitWidth with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormatter_UnitWidth with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormatter_UnitWidth with Eq::{equal, not_equal}

///|
pub extend NumberFormatter_UnitWidth with Hash::{hash_combine, hash}

///|
pub extend NumberFormatter_UnitWidth with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberFormatter_UnitWidth with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberFormatter_UnitWidth",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberFormatter_UnitWidth with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormatter_UnitWidth {
  fn as_number_formatter_unit_width(Self) -> NumberFormatter_UnitWidth
}

///|
pub impl IsNumberFormatter_UnitWidth for NumberFormatter_UnitWidth with fn as_number_formatter_unit_width(
  self,
) {
  self
}

///|
pub extend NumberFormatter_UnitWidth with IsNumberFormatter_UnitWidth::{
  as_number_formatter_unit_width,
}

///|
pub impl @JavaIo.IsSerializable for NumberFormatter_UnitWidth with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_UnitWidth with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for NumberFormatter_UnitWidth with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_UnitWidth with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for NumberFormatter_UnitWidth with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NumberFormatter_UnitWidth with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for NumberFormatter_UnitWidth with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberFormatter_UnitWidth with @JavaLang.IsObject::{as_object}

///|
let f_number_formatter_unit_width__formal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$UnitWidth", b"FORMAL", b"Landroid/icu/number/NumberFormatter$UnitWidth;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.UnitWidth#FORMAL>
pub fn NumberFormatter_UnitWidth::get_formal() -> NumberFormatter_UnitWidth raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_number_formatter_unit_width__formal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_UnitWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_UnitWidth::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_UnitWidth::formal_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_number_formatter_unit_width__full_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$UnitWidth", b"FULL_NAME", b"Landroid/icu/number/NumberFormatter$UnitWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.UnitWidth#FULL_NAME>
pub fn NumberFormatter_UnitWidth::get_full_name() -> NumberFormatter_UnitWidth raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_unit_width__full_name.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_UnitWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_UnitWidth::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_UnitWidth::full_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_unit_width__hidden : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$UnitWidth", b"HIDDEN", b"Landroid/icu/number/NumberFormatter$UnitWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.UnitWidth#HIDDEN>
pub fn NumberFormatter_UnitWidth::get_hidden() -> NumberFormatter_UnitWidth raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_unit_width__hidden.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_UnitWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_UnitWidth::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_UnitWidth::hidden_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_unit_width__iso_code : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$UnitWidth", b"ISO_CODE", b"Landroid/icu/number/NumberFormatter$UnitWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.UnitWidth#ISO_CODE>
pub fn NumberFormatter_UnitWidth::get_iso_code() -> NumberFormatter_UnitWidth raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_unit_width__iso_code.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_UnitWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_UnitWidth::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_UnitWidth::iso_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_unit_width__narrow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$UnitWidth", b"NARROW", b"Landroid/icu/number/NumberFormatter$UnitWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.UnitWidth#NARROW>
pub fn NumberFormatter_UnitWidth::get_narrow() -> NumberFormatter_UnitWidth raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_unit_width__narrow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_UnitWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_UnitWidth::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_UnitWidth::narrow_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_unit_width__short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$UnitWidth", b"SHORT", b"Landroid/icu/number/NumberFormatter$UnitWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.UnitWidth#SHORT>
pub fn NumberFormatter_UnitWidth::get_short() -> NumberFormatter_UnitWidth raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_unit_width__short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_UnitWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_UnitWidth::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_UnitWidth::short_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_unit_width__variant : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$UnitWidth", b"VARIANT", b"Landroid/icu/number/NumberFormatter$UnitWidth;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.UnitWidth#VARIANT>
pub fn NumberFormatter_UnitWidth::get_variant() -> NumberFormatter_UnitWidth raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_number_formatter_unit_width__variant.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_UnitWidth::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_UnitWidth::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_UnitWidth::variant_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_number_formatter_unit_width__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$UnitWidth", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/number/NumberFormatter$UnitWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.UnitWidth#valueOf(java.lang.String)>
pub fn NumberFormatter_UnitWidth::value_of(
  name : String,
) -> NumberFormatter_UnitWidth? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_number_formatter_unit_width__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_number_formatter_unit_width__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_number_formatter_unit_width__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(NumberFormatter_UnitWidth::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_UnitWidth::value_of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_unit_width__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$UnitWidth", b"values", b"()[Landroid/icu/number/NumberFormatter$UnitWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.UnitWidth#values()>
pub fn NumberFormatter_UnitWidth::values() -> @JniRuntime.JObjectArray[
  NumberFormatter_UnitWidth,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_unit_width__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_UnitWidth::values_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberFormatter_UnitWidth::cast(
  obj : T,
) -> NumberFormatter_UnitWidth? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NumberFormatter_UnitWidth::name(
  self : NumberFormatter_UnitWidth,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_UnitWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NumberFormatter_UnitWidth::ordinal(
  self : NumberFormatter_UnitWidth,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_UnitWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NumberFormatter_UnitWidth::to_string_(
  self : NumberFormatter_UnitWidth,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_UnitWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NumberFormatter_UnitWidth::equals(
  self : NumberFormatter_UnitWidth,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NumberFormatter_UnitWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NumberFormatter_UnitWidth::hash_code(
  self : NumberFormatter_UnitWidth,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_UnitWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NumberFormatter_UnitWidth::clone(
  self : NumberFormatter_UnitWidth,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NumberFormatter_UnitWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNumberFormatter_UnitWidth] NumberFormatter_UnitWidth::compare_to(
  self : NumberFormatter_UnitWidth,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_UnitWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_number_formatter_unit_width())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NumberFormatter_UnitWidth::declaring_class(
  self : NumberFormatter_UnitWidth,
) -> @JavaLang.Class[NumberFormatter_UnitWidth] {
  let super_ : @JavaLang.Enum[NumberFormatter_UnitWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NumberFormatter_UnitWidth::finalize(
  self : NumberFormatter_UnitWidth,
) -> Unit {
  let super_ : @JavaLang.Enum[NumberFormatter_UnitWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

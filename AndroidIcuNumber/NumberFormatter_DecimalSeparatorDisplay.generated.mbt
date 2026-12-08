///|
/// signature: Ljava/lang/Enum<Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.DecimalSeparatorDisplay>
/// java: android.icu.number.NumberFormatter$DecimalSeparatorDisplay
pub struct NumberFormatter_DecimalSeparatorDisplay(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_DecimalSeparatorDisplay with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_DecimalSeparatorDisplay with fn from_jobject(
  obj,
) {
  NumberFormatter_DecimalSeparatorDisplay(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_DecimalSeparatorDisplay with fn static_class_name() {
  Some(b"android/icu/number/NumberFormatter$DecimalSeparatorDisplay")
}

///|
pub impl Eq for NumberFormatter_DecimalSeparatorDisplay with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NumberFormatter_DecimalSeparatorDisplay with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberFormatter_DecimalSeparatorDisplay with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormatter_DecimalSeparatorDisplay with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormatter_DecimalSeparatorDisplay with Eq::{equal, not_equal}

///|
pub extend NumberFormatter_DecimalSeparatorDisplay with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NumberFormatter_DecimalSeparatorDisplay with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NumberFormatter_DecimalSeparatorDisplay with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NumberFormatter_DecimalSeparatorDisplay",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberFormatter_DecimalSeparatorDisplay with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormatter_DecimalSeparatorDisplay {
  fn as_number_formatter_decimal_separator_display(Self) -> NumberFormatter_DecimalSeparatorDisplay
}

///|
pub impl IsNumberFormatter_DecimalSeparatorDisplay for NumberFormatter_DecimalSeparatorDisplay with fn as_number_formatter_decimal_separator_display(
  self,
) {
  self
}

///|
pub extend NumberFormatter_DecimalSeparatorDisplay with IsNumberFormatter_DecimalSeparatorDisplay::{
  as_number_formatter_decimal_separator_display,
}

///|
pub impl @JavaIo.IsSerializable for NumberFormatter_DecimalSeparatorDisplay with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_DecimalSeparatorDisplay with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for NumberFormatter_DecimalSeparatorDisplay with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_DecimalSeparatorDisplay with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for NumberFormatter_DecimalSeparatorDisplay with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NumberFormatter_DecimalSeparatorDisplay with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for NumberFormatter_DecimalSeparatorDisplay with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberFormatter_DecimalSeparatorDisplay with @JavaLang.IsObject::{
  as_object,
}

///|
let f_number_formatter_decimal_separator_display__always : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$DecimalSeparatorDisplay", b"ALWAYS", b"Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.DecimalSeparatorDisplay#ALWAYS>
pub fn NumberFormatter_DecimalSeparatorDisplay::get_always() -> NumberFormatter_DecimalSeparatorDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_decimal_separator_display__always.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_DecimalSeparatorDisplay::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberFormatter_DecimalSeparatorDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_DecimalSeparatorDisplay::always_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_decimal_separator_display__auto : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$DecimalSeparatorDisplay", b"AUTO", b"Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.DecimalSeparatorDisplay#AUTO>
pub fn NumberFormatter_DecimalSeparatorDisplay::get_auto() -> NumberFormatter_DecimalSeparatorDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_decimal_separator_display__auto.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_DecimalSeparatorDisplay::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberFormatter_DecimalSeparatorDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_DecimalSeparatorDisplay::auto_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_decimal_separator_display__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$DecimalSeparatorDisplay", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.DecimalSeparatorDisplay#valueOf(java.lang.String)>
pub fn NumberFormatter_DecimalSeparatorDisplay::value_of(
  name : String,
) -> NumberFormatter_DecimalSeparatorDisplay? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_number_formatter_decimal_separator_display__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_number_formatter_decimal_separator_display__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_number_formatter_decimal_separator_display__value_of.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(NumberFormatter_DecimalSeparatorDisplay::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_DecimalSeparatorDisplay::value_of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_decimal_separator_display__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$DecimalSeparatorDisplay", b"values", b"()[Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.DecimalSeparatorDisplay#values()>
pub fn NumberFormatter_DecimalSeparatorDisplay::values() -> @JniRuntime.JObjectArray[
  NumberFormatter_DecimalSeparatorDisplay,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_decimal_separator_display__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_DecimalSeparatorDisplay::values_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberFormatter_DecimalSeparatorDisplay::cast(
  obj : T,
) -> NumberFormatter_DecimalSeparatorDisplay? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NumberFormatter_DecimalSeparatorDisplay::name(
  self : NumberFormatter_DecimalSeparatorDisplay,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_DecimalSeparatorDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NumberFormatter_DecimalSeparatorDisplay::ordinal(
  self : NumberFormatter_DecimalSeparatorDisplay,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_DecimalSeparatorDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NumberFormatter_DecimalSeparatorDisplay::to_string_(
  self : NumberFormatter_DecimalSeparatorDisplay,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_DecimalSeparatorDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NumberFormatter_DecimalSeparatorDisplay::equals(
  self : NumberFormatter_DecimalSeparatorDisplay,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NumberFormatter_DecimalSeparatorDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NumberFormatter_DecimalSeparatorDisplay::hash_code(
  self : NumberFormatter_DecimalSeparatorDisplay,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_DecimalSeparatorDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NumberFormatter_DecimalSeparatorDisplay::clone(
  self : NumberFormatter_DecimalSeparatorDisplay,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NumberFormatter_DecimalSeparatorDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNumberFormatter_DecimalSeparatorDisplay] NumberFormatter_DecimalSeparatorDisplay::compare_to(
  self : NumberFormatter_DecimalSeparatorDisplay,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_DecimalSeparatorDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_number_formatter_decimal_separator_display())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NumberFormatter_DecimalSeparatorDisplay::declaring_class(
  self : NumberFormatter_DecimalSeparatorDisplay,
) -> @JavaLang.Class[NumberFormatter_DecimalSeparatorDisplay] {
  let super_ : @JavaLang.Enum[NumberFormatter_DecimalSeparatorDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NumberFormatter_DecimalSeparatorDisplay::finalize(
  self : NumberFormatter_DecimalSeparatorDisplay,
) -> Unit {
  let super_ : @JavaLang.Enum[NumberFormatter_DecimalSeparatorDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

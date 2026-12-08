///|
/// signature: Ljava/lang/Enum<Landroid/icu/number/NumberFormatter$TrailingZeroDisplay;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.TrailingZeroDisplay>
/// java: android.icu.number.NumberFormatter$TrailingZeroDisplay
pub struct NumberFormatter_TrailingZeroDisplay(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_TrailingZeroDisplay with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_TrailingZeroDisplay with fn from_jobject(
  obj,
) {
  NumberFormatter_TrailingZeroDisplay(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_TrailingZeroDisplay with fn static_class_name() {
  Some(b"android/icu/number/NumberFormatter$TrailingZeroDisplay")
}

///|
pub impl Eq for NumberFormatter_TrailingZeroDisplay with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberFormatter_TrailingZeroDisplay with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberFormatter_TrailingZeroDisplay with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormatter_TrailingZeroDisplay with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormatter_TrailingZeroDisplay with Eq::{equal, not_equal}

///|
pub extend NumberFormatter_TrailingZeroDisplay with Hash::{hash_combine, hash}

///|
pub extend NumberFormatter_TrailingZeroDisplay with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberFormatter_TrailingZeroDisplay with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NumberFormatter_TrailingZeroDisplay",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberFormatter_TrailingZeroDisplay with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormatter_TrailingZeroDisplay {
  fn as_number_formatter_trailing_zero_display(Self) -> NumberFormatter_TrailingZeroDisplay
}

///|
pub impl IsNumberFormatter_TrailingZeroDisplay for NumberFormatter_TrailingZeroDisplay with fn as_number_formatter_trailing_zero_display(
  self,
) {
  self
}

///|
pub extend NumberFormatter_TrailingZeroDisplay with IsNumberFormatter_TrailingZeroDisplay::{
  as_number_formatter_trailing_zero_display,
}

///|
pub impl @JavaIo.IsSerializable for NumberFormatter_TrailingZeroDisplay with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_TrailingZeroDisplay with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for NumberFormatter_TrailingZeroDisplay with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_TrailingZeroDisplay with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for NumberFormatter_TrailingZeroDisplay with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NumberFormatter_TrailingZeroDisplay with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for NumberFormatter_TrailingZeroDisplay with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberFormatter_TrailingZeroDisplay with @JavaLang.IsObject::{
  as_object,
}

///|
let f_number_formatter_trailing_zero_display__auto : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$TrailingZeroDisplay", b"AUTO", b"Landroid/icu/number/NumberFormatter$TrailingZeroDisplay;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.TrailingZeroDisplay#AUTO>
pub fn NumberFormatter_TrailingZeroDisplay::get_auto() -> NumberFormatter_TrailingZeroDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_number_formatter_trailing_zero_display__auto.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_TrailingZeroDisplay::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberFormatter_TrailingZeroDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_TrailingZeroDisplay::auto_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_number_formatter_trailing_zero_display__hide_if_whole : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$TrailingZeroDisplay", b"HIDE_IF_WHOLE", b"Landroid/icu/number/NumberFormatter$TrailingZeroDisplay;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.TrailingZeroDisplay#HIDE_IF_WHOLE>
pub fn NumberFormatter_TrailingZeroDisplay::get_hide_if_whole() -> NumberFormatter_TrailingZeroDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_number_formatter_trailing_zero_display__hide_if_whole.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_TrailingZeroDisplay::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberFormatter_TrailingZeroDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_TrailingZeroDisplay::hide_if_whole_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_number_formatter_trailing_zero_display__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$TrailingZeroDisplay", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/number/NumberFormatter$TrailingZeroDisplay;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.TrailingZeroDisplay#valueOf(java.lang.String)>
pub fn NumberFormatter_TrailingZeroDisplay::value_of(
  name : String,
) -> NumberFormatter_TrailingZeroDisplay? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_number_formatter_trailing_zero_display__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_number_formatter_trailing_zero_display__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_number_formatter_trailing_zero_display__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(NumberFormatter_TrailingZeroDisplay::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_TrailingZeroDisplay::value_of_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_number_formatter_trailing_zero_display__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$TrailingZeroDisplay", b"values", b"()[Landroid/icu/number/NumberFormatter$TrailingZeroDisplay;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.TrailingZeroDisplay#values()>
pub fn NumberFormatter_TrailingZeroDisplay::values() -> @JniRuntime.JObjectArray[
  NumberFormatter_TrailingZeroDisplay,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_number_formatter_trailing_zero_display__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_TrailingZeroDisplay::values_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberFormatter_TrailingZeroDisplay::cast(
  obj : T,
) -> NumberFormatter_TrailingZeroDisplay? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NumberFormatter_TrailingZeroDisplay::name(
  self : NumberFormatter_TrailingZeroDisplay,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_TrailingZeroDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NumberFormatter_TrailingZeroDisplay::ordinal(
  self : NumberFormatter_TrailingZeroDisplay,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_TrailingZeroDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NumberFormatter_TrailingZeroDisplay::to_string_(
  self : NumberFormatter_TrailingZeroDisplay,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_TrailingZeroDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NumberFormatter_TrailingZeroDisplay::equals(
  self : NumberFormatter_TrailingZeroDisplay,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NumberFormatter_TrailingZeroDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NumberFormatter_TrailingZeroDisplay::hash_code(
  self : NumberFormatter_TrailingZeroDisplay,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_TrailingZeroDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NumberFormatter_TrailingZeroDisplay::clone(
  self : NumberFormatter_TrailingZeroDisplay,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NumberFormatter_TrailingZeroDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNumberFormatter_TrailingZeroDisplay] NumberFormatter_TrailingZeroDisplay::compare_to(
  self : NumberFormatter_TrailingZeroDisplay,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_TrailingZeroDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_number_formatter_trailing_zero_display())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NumberFormatter_TrailingZeroDisplay::declaring_class(
  self : NumberFormatter_TrailingZeroDisplay,
) -> @JavaLang.Class[NumberFormatter_TrailingZeroDisplay] {
  let super_ : @JavaLang.Enum[NumberFormatter_TrailingZeroDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NumberFormatter_TrailingZeroDisplay::finalize(
  self : NumberFormatter_TrailingZeroDisplay,
) -> Unit {
  let super_ : @JavaLang.Enum[NumberFormatter_TrailingZeroDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

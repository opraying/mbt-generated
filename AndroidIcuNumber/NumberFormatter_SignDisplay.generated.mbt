///|
/// signature: Ljava/lang/Enum<Landroid/icu/number/NumberFormatter$SignDisplay;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay>
/// java: android.icu.number.NumberFormatter$SignDisplay
pub struct NumberFormatter_SignDisplay(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_SignDisplay with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_SignDisplay with fn from_jobject(
  obj,
) {
  NumberFormatter_SignDisplay(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_SignDisplay with fn static_class_name() {
  Some(b"android/icu/number/NumberFormatter$SignDisplay")
}

///|
pub impl Eq for NumberFormatter_SignDisplay with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberFormatter_SignDisplay with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberFormatter_SignDisplay with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormatter_SignDisplay with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormatter_SignDisplay with Eq::{equal, not_equal}

///|
pub extend NumberFormatter_SignDisplay with Hash::{hash_combine, hash}

///|
pub extend NumberFormatter_SignDisplay with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberFormatter_SignDisplay with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberFormatter_SignDisplay",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberFormatter_SignDisplay with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormatter_SignDisplay {
  fn as_number_formatter_sign_display(Self) -> NumberFormatter_SignDisplay
}

///|
pub impl IsNumberFormatter_SignDisplay for NumberFormatter_SignDisplay with fn as_number_formatter_sign_display(
  self,
) {
  self
}

///|
pub extend NumberFormatter_SignDisplay with IsNumberFormatter_SignDisplay::{
  as_number_formatter_sign_display,
}

///|
pub impl @JavaIo.IsSerializable for NumberFormatter_SignDisplay with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_SignDisplay with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for NumberFormatter_SignDisplay with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_SignDisplay with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for NumberFormatter_SignDisplay with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NumberFormatter_SignDisplay with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for NumberFormatter_SignDisplay with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberFormatter_SignDisplay with @JavaLang.IsObject::{as_object}

///|
let f_number_formatter_sign_display__accounting : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"ACCOUNTING", b"Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#ACCOUNTING>
pub fn NumberFormatter_SignDisplay::get_accounting() -> NumberFormatter_SignDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_sign_display__accounting.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_SignDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_SignDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_SignDisplay::accounting_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_sign_display__accounting_always : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"ACCOUNTING_ALWAYS", b"Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#ACCOUNTING_ALWAYS>
pub fn NumberFormatter_SignDisplay::get_accounting_always() -> NumberFormatter_SignDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_sign_display__accounting_always.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_SignDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_SignDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_SignDisplay::accounting_always_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_sign_display__accounting_except_zero : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"ACCOUNTING_EXCEPT_ZERO", b"Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#ACCOUNTING_EXCEPT_ZERO>
pub fn NumberFormatter_SignDisplay::get_accounting_except_zero() -> NumberFormatter_SignDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_number_formatter_sign_display__accounting_except_zero.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_SignDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_SignDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_SignDisplay::accounting_except_zero_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_sign_display__accounting_negative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"ACCOUNTING_NEGATIVE", b"Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#ACCOUNTING_NEGATIVE>
pub fn NumberFormatter_SignDisplay::get_accounting_negative() -> NumberFormatter_SignDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_number_formatter_sign_display__accounting_negative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_SignDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_SignDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_SignDisplay::accounting_negative_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_number_formatter_sign_display__always : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"ALWAYS", b"Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#ALWAYS>
pub fn NumberFormatter_SignDisplay::get_always() -> NumberFormatter_SignDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_sign_display__always.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_SignDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_SignDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_SignDisplay::always_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_sign_display__auto : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"AUTO", b"Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#AUTO>
pub fn NumberFormatter_SignDisplay::get_auto() -> NumberFormatter_SignDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_sign_display__auto.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_SignDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_SignDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_SignDisplay::auto_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_sign_display__except_zero : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"EXCEPT_ZERO", b"Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#EXCEPT_ZERO>
pub fn NumberFormatter_SignDisplay::get_except_zero() -> NumberFormatter_SignDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_sign_display__except_zero.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_SignDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_SignDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_SignDisplay::except_zero_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_formatter_sign_display__negative : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"NEGATIVE", b"Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#NEGATIVE>
pub fn NumberFormatter_SignDisplay::get_negative() -> NumberFormatter_SignDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_number_formatter_sign_display__negative.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_SignDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_SignDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_SignDisplay::negative_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_number_formatter_sign_display__never : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"NEVER", b"Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#NEVER>
pub fn NumberFormatter_SignDisplay::get_never() -> NumberFormatter_SignDisplay raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_number_formatter_sign_display__never.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_SignDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_SignDisplay::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_SignDisplay::never_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_sign_display__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#valueOf(java.lang.String)>
pub fn NumberFormatter_SignDisplay::value_of(
  name : String,
) -> NumberFormatter_SignDisplay? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_number_formatter_sign_display__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_number_formatter_sign_display__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_number_formatter_sign_display__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(NumberFormatter_SignDisplay::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_SignDisplay::value_of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_sign_display__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$SignDisplay", b"values", b"()[Landroid/icu/number/NumberFormatter$SignDisplay;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.SignDisplay#values()>
pub fn NumberFormatter_SignDisplay::values() -> @JniRuntime.JObjectArray[
  NumberFormatter_SignDisplay,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_sign_display__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_SignDisplay::values_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberFormatter_SignDisplay::cast(
  obj : T,
) -> NumberFormatter_SignDisplay? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NumberFormatter_SignDisplay::name(
  self : NumberFormatter_SignDisplay,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_SignDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NumberFormatter_SignDisplay::ordinal(
  self : NumberFormatter_SignDisplay,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_SignDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NumberFormatter_SignDisplay::to_string_(
  self : NumberFormatter_SignDisplay,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_SignDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NumberFormatter_SignDisplay::equals(
  self : NumberFormatter_SignDisplay,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NumberFormatter_SignDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NumberFormatter_SignDisplay::hash_code(
  self : NumberFormatter_SignDisplay,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_SignDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NumberFormatter_SignDisplay::clone(
  self : NumberFormatter_SignDisplay,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NumberFormatter_SignDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNumberFormatter_SignDisplay] NumberFormatter_SignDisplay::compare_to(
  self : NumberFormatter_SignDisplay,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_SignDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_number_formatter_sign_display())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NumberFormatter_SignDisplay::declaring_class(
  self : NumberFormatter_SignDisplay,
) -> @JavaLang.Class[NumberFormatter_SignDisplay] {
  let super_ : @JavaLang.Enum[NumberFormatter_SignDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NumberFormatter_SignDisplay::finalize(
  self : NumberFormatter_SignDisplay,
) -> Unit {
  let super_ : @JavaLang.Enum[NumberFormatter_SignDisplay] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}

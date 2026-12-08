///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/ScientificNotation>
/// java: android.icu.number.ScientificNotation
pub struct ScientificNotation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScientificNotation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScientificNotation with fn from_jobject(obj) {
  ScientificNotation(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScientificNotation with fn static_class_name() {
  Some(b"android/icu/number/ScientificNotation")
}

///|
pub impl Eq for ScientificNotation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScientificNotation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScientificNotation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScientificNotation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScientificNotation with Eq::{equal, not_equal}

///|
pub extend ScientificNotation with Hash::{hash_combine, hash}

///|
pub extend ScientificNotation with Show::{output, to_string}

///|
pub impl @debug.Debug for ScientificNotation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScientificNotation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScientificNotation with @debug.Debug::{to_repr}

///|
pub(open) trait IsScientificNotation {
  fn as_scientific_notation(Self) -> ScientificNotation
}

///|
pub impl IsScientificNotation for ScientificNotation with fn as_scientific_notation(
  self,
) {
  self
}

///|
pub extend ScientificNotation with IsScientificNotation::{
  as_scientific_notation,
}

///|
pub impl IsNotation for ScientificNotation with fn as_notation(self) {
  Notation::from_jobject(self.0)
}

///|
pub extend ScientificNotation with IsNotation::{as_notation}

///|
pub impl @JavaLang.IsObject for ScientificNotation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScientificNotation with @JavaLang.IsObject::{as_object}

///|
let m_scientific_notation__with_exponent_sign_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/ScientificNotation", b"withExponentSignDisplay", b"(Landroid/icu/number/NumberFormatter$SignDisplay;)Landroid/icu/number/ScientificNotation;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/ScientificNotation#withExponentSignDisplay(android.icu.number.NumberFormatter.SignDisplay)>
pub fn[T : IsNumberFormatter_SignDisplay] ScientificNotation::with_exponent_sign_display(
  self : ScientificNotation,
  exponent_sign_display : T,
) -> ScientificNotation? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_scientific_notation__with_exponent_sign_display.invoke_obj_obj(
    self.0,
    exponent_sign_display.as_number_formatter_sign_display().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ScientificNotation::from_jobject(obj))
  }
}

///|
pub fn ScientificNotation::with_exponent_sign_display_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_scientific_notation__with_min_exponent_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/ScientificNotation", b"withMinExponentDigits", b"(I)Landroid/icu/number/ScientificNotation;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/ScientificNotation#withMinExponentDigits(int)>
pub fn ScientificNotation::with_min_exponent_digits(
  self : ScientificNotation,
  min_exponent_digits : Int32,
) -> ScientificNotation? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_scientific_notation__with_min_exponent_digits.invoke_obj_i32(
    self.0,
    min_exponent_digits,
  )
  match value {
    None => None
    Some(obj) => Some(ScientificNotation::from_jobject(obj))
  }
}

///|
pub fn ScientificNotation::with_min_exponent_digits_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] ScientificNotation::cast(
  obj : T,
) -> ScientificNotation? {
  @JniRuntime.cast(obj.as_jobject())
}

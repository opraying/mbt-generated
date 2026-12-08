///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Notation>
/// java: android.icu.number.Notation
pub struct Notation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notation with fn from_jobject(obj) {
  Notation(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notation with fn static_class_name() {
  Some(b"android/icu/number/Notation")
}

///|
pub impl Eq for Notation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notation with Eq::{equal, not_equal}

///|
pub extend Notation with Hash::{hash_combine, hash}

///|
pub extend Notation with Show::{output, to_string}

///|
pub impl @debug.Debug for Notation with fn to_repr(self) {
  @debug.Repr::opaque_("Notation", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Notation with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotation {
  fn as_notation(Self) -> Notation
}

///|
pub impl IsNotation for Notation with fn as_notation(self) {
  self
}

///|
pub extend Notation with IsNotation::{as_notation}

///|
pub impl @JavaLang.IsObject for Notation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notation with @JavaLang.IsObject::{as_object}

///|
let m_notation__compact_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Notation", b"compactLong", b"()Landroid/icu/number/CompactNotation;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Notation#compactLong()>
pub fn Notation::compact_long() -> CompactNotation? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notation__compact_long.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(CompactNotation::from_jobject(obj))
  }
}

///|
pub fn Notation::compact_long_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notation__compact_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Notation", b"compactShort", b"()Landroid/icu/number/CompactNotation;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Notation#compactShort()>
pub fn Notation::compact_short() -> CompactNotation? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notation__compact_short.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(CompactNotation::from_jobject(obj))
  }
}

///|
pub fn Notation::compact_short_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notation__engineering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Notation", b"engineering", b"()Landroid/icu/number/ScientificNotation;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Notation#engineering()>
pub fn Notation::engineering() -> ScientificNotation? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notation__engineering.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(ScientificNotation::from_jobject(obj))
  }
}

///|
pub fn Notation::engineering_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notation__scientific : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Notation", b"scientific", b"()Landroid/icu/number/ScientificNotation;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Notation#scientific()>
pub fn Notation::scientific() -> ScientificNotation? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notation__scientific.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(ScientificNotation::from_jobject(obj))
  }
}

///|
pub fn Notation::scientific_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notation__simple : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Notation", b"simple", b"()Landroid/icu/number/SimpleNotation;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Notation#simple()>
pub fn Notation::simple() -> SimpleNotation? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notation__simple.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(SimpleNotation::from_jobject(obj))
  }
}

///|
pub fn Notation::simple_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] Notation::cast(obj : T) -> Notation? {
  @JniRuntime.cast(obj.as_jobject())
}

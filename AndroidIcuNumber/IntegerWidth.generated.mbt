///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/IntegerWidth>
/// java: android.icu.number.IntegerWidth
pub struct IntegerWidth(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntegerWidth with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntegerWidth with fn from_jobject(obj) {
  IntegerWidth(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntegerWidth with fn static_class_name() {
  Some(b"android/icu/number/IntegerWidth")
}

///|
pub impl Eq for IntegerWidth with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntegerWidth with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntegerWidth with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntegerWidth with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntegerWidth with Eq::{equal, not_equal}

///|
pub extend IntegerWidth with Hash::{hash_combine, hash}

///|
pub extend IntegerWidth with Show::{output, to_string}

///|
pub impl @debug.Debug for IntegerWidth with fn to_repr(self) {
  @debug.Repr::opaque_("IntegerWidth", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IntegerWidth with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntegerWidth {
  fn as_integer_width(Self) -> IntegerWidth
}

///|
pub impl IsIntegerWidth for IntegerWidth with fn as_integer_width(self) {
  self
}

///|
pub extend IntegerWidth with IsIntegerWidth::{as_integer_width}

///|
pub impl @JavaLang.IsObject for IntegerWidth with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntegerWidth with @JavaLang.IsObject::{as_object}

///|
let m_integer_width__truncate_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/IntegerWidth", b"truncateAt", b"(I)Landroid/icu/number/IntegerWidth;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/IntegerWidth#truncateAt(int)>
pub fn IntegerWidth::truncate_at(
  self : IntegerWidth,
  max_int : Int32,
) -> IntegerWidth? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_integer_width__truncate_at.invoke_obj_i32(self.0, max_int)
  match value {
    None => None
    Some(obj) => Some(IntegerWidth::from_jobject(obj))
  }
}

///|
pub fn IntegerWidth::truncate_at_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_integer_width__zero_fill_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/IntegerWidth", b"zeroFillTo", b"(I)Landroid/icu/number/IntegerWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/IntegerWidth#zeroFillTo(int)>
pub fn IntegerWidth::zero_fill_to(
  min_int : Int32,
) -> IntegerWidth? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_integer_width__zero_fill_to.invoke_static_obj_i32(min_int)
  match value {
    None => None
    Some(obj) => Some(IntegerWidth::from_jobject(obj))
  }
}

///|
pub fn IntegerWidth::zero_fill_to_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] IntegerWidth::cast(obj : T) -> IntegerWidth? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Scale>
/// java: android.icu.number.Scale
pub struct Scale(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Scale with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Scale with fn from_jobject(obj) {
  Scale(obj)
}

///|
pub impl @JniRuntime.JavaObject for Scale with fn static_class_name() {
  Some(b"android/icu/number/Scale")
}

///|
pub impl Eq for Scale with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Scale with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Scale with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Scale with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Scale with Eq::{equal, not_equal}

///|
pub extend Scale with Hash::{hash_combine, hash}

///|
pub extend Scale with Show::{output, to_string}

///|
pub impl @debug.Debug for Scale with fn to_repr(self) {
  @debug.Repr::opaque_("Scale", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Scale with @debug.Debug::{to_repr}

///|
pub(open) trait IsScale {
  fn as_scale(Self) -> Scale
}

///|
pub impl IsScale for Scale with fn as_scale(self) {
  self
}

///|
pub extend Scale with IsScale::{as_scale}

///|
pub impl @JavaLang.IsObject for Scale with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Scale with @JavaLang.IsObject::{as_object}

///|
let m_scale__by_big_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Scale", b"byBigDecimal", b"(Ljava/math/BigDecimal;)Landroid/icu/number/Scale;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Scale#byBigDecimal(java.math.BigDecimal)>
pub fn[T : @JavaMath.IsBigDecimal] Scale::by_big_decimal(
  multiplicand : T,
) -> Scale? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_scale__by_big_decimal.invoke_static_obj_obj(
    multiplicand.as_big_decimal().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Scale::from_jobject(obj))
  }
}

///|
pub fn Scale::by_big_decimal_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_scale__by_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Scale", b"byDouble", b"(D)Landroid/icu/number/Scale;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Scale#byDouble(double)>
pub fn Scale::by_double(
  multiplicand : Double,
) -> Scale? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_scale__by_double.borrow_args(1)
  args.set_f64(0, multiplicand)
  let value = m_scale__by_double.invoke_static_obj(args)
  m_scale__by_double.release_args()
  match value {
    None => None
    Some(obj) => Some(Scale::from_jobject(obj))
  }
}

///|
pub fn Scale::by_double_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_scale__by_double_and_power_of_ten : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Scale", b"byDoubleAndPowerOfTen", b"(DI)Landroid/icu/number/Scale;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Scale#byDoubleAndPowerOfTen(double,%20int)>
pub fn Scale::by_double_and_power_of_ten(
  multiplicand : Double,
  power : Int32,
) -> Scale? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_scale__by_double_and_power_of_ten.borrow_args(2)
  args.set_f64(0, multiplicand)
  args.set_i32(1, power)
  let value = m_scale__by_double_and_power_of_ten.invoke_static_obj(args)
  m_scale__by_double_and_power_of_ten.release_args()
  match value {
    None => None
    Some(obj) => Some(Scale::from_jobject(obj))
  }
}

///|
pub fn Scale::by_double_and_power_of_ten_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_scale__none : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Scale", b"none", b"()Landroid/icu/number/Scale;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Scale#none()>
pub fn Scale::none() -> Scale? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_scale__none.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Scale::from_jobject(obj))
  }
}

///|
pub fn Scale::none_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_scale__power_of_ten : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/Scale", b"powerOfTen", b"(I)Landroid/icu/number/Scale;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/Scale#powerOfTen(int)>
pub fn Scale::power_of_ten(power : Int32) -> Scale? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_scale__power_of_ten.invoke_static_obj_i32(power)
  match value {
    None => None
    Some(obj) => Some(Scale::from_jobject(obj))
  }
}

///|
pub fn Scale::power_of_ten_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] Scale::cast(obj : T) -> Scale? {
  @JniRuntime.cast(obj.as_jobject())
}

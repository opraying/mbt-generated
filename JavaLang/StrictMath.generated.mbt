///|
/// The class `StrictMath` contains methods for performing basic numeric operations such as the elementary exponential, logarithm, square root, and trigonometric functions.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath>
/// java: java.lang.StrictMath
pub struct StrictMath(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StrictMath with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StrictMath with fn from_jobject(obj) {
  StrictMath(obj)
}

///|
pub impl @JniRuntime.JavaObject for StrictMath with fn static_class_name() {
  Some(b"java/lang/StrictMath")
}

///|
pub impl Eq for StrictMath with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StrictMath with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StrictMath with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StrictMath with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StrictMath with Eq::{equal, not_equal}

///|
pub extend StrictMath with Hash::{hash_combine, hash}

///|
pub extend StrictMath with Show::{output, to_string}

///|
pub impl @debug.Debug for StrictMath with fn to_repr(self) {
  @debug.Repr::opaque_("StrictMath", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StrictMath with @debug.Debug::{to_repr}

///|
pub(open) trait IsStrictMath {
  fn as_strict_math(Self) -> StrictMath
}

///|
pub impl IsStrictMath for StrictMath with fn as_strict_math(self) {
  self
}

///|
pub extend StrictMath with IsStrictMath::{as_strict_math}

///|
pub impl IsObject for StrictMath with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend StrictMath with IsObject::{as_object}

///|
let f_strict_math__e : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/StrictMath", b"E", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#E>
pub fn StrictMath::get_e() -> Double {
  f_strict_math__e.get_static_f64()
}

///|
let f_strict_math__pi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/StrictMath", b"PI", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#PI>
pub fn StrictMath::get_pi() -> Double {
  f_strict_math__pi.get_static_f64()
}

///|
let f_strict_math__tau : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/StrictMath", b"TAU", b"D", true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#TAU>
pub fn StrictMath::get_tau() -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  f_strict_math__tau.get_static_f64()
}

///|
pub fn StrictMath::tau_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__abs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"abs", b"(D)D", true,
)

///|
/// Returns the absolute value of a `double` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#abs(double)>
pub fn StrictMath::abs(a : Double) -> Double {
  let args = m_strict_math__abs.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__abs.invoke_static_f64(args)
  m_strict_math__abs.release_args()
  value
}

///|
let m_strict_math__abs_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"absExact", b"(I)I", true,
)

///|
/// Returns the mathematical absolute value of an `int` value if it is exactly representable as an `int`, throwing `ArithmeticException` if the result overflows the positive `int` range.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#absExact(int)>
pub fn StrictMath::abs_exact(a : Int32) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_strict_math__abs_exact.borrow_args(1)
  args.set_i32(0, a)
  let value = m_strict_math__abs_exact.invoke_static_i32(args)
  m_strict_math__abs_exact.release_args()
  value
}

///|
pub fn StrictMath::abs_exact_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_strict_math__abs_exact_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"absExact", b"(J)J", true,
)

///|
/// Returns the mathematical absolute value of an `long` value if it is exactly representable as an `long`, throwing `ArithmeticException` if the result overflows the positive `long` range.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#absExact(long)>
pub fn StrictMath::abs_exact_long(
  a : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_strict_math__abs_exact_long.borrow_args(1)
  args.set_i64(0, a)
  let value = m_strict_math__abs_exact_long.invoke_static_i64(args)
  m_strict_math__abs_exact_long.release_args()
  value
}

///|
pub fn StrictMath::abs_exact_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_strict_math__abs_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"abs", b"(F)F", true,
)

///|
/// Returns the absolute value of a `float` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#abs(float)>
pub fn StrictMath::abs_float(a : Float) -> Float {
  let args = m_strict_math__abs_float.borrow_args(1)
  args.set_f32(0, a)
  let value = m_strict_math__abs_float.invoke_static_f32(args)
  m_strict_math__abs_float.release_args()
  value
}

///|
let m_strict_math__abs_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"abs", b"(I)I", true,
)

///|
/// Returns the absolute value of an `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#abs(int)>
pub fn StrictMath::abs_int(a : Int32) -> Int32 {
  let args = m_strict_math__abs_int.borrow_args(1)
  args.set_i32(0, a)
  let value = m_strict_math__abs_int.invoke_static_i32(args)
  m_strict_math__abs_int.release_args()
  value
}

///|
let m_strict_math__abs_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"abs", b"(J)J", true,
)

///|
/// Returns the absolute value of a `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#abs(long)>
pub fn StrictMath::abs_long(a : Int64) -> Int64 {
  let args = m_strict_math__abs_long.borrow_args(1)
  args.set_i64(0, a)
  let value = m_strict_math__abs_long.invoke_static_i64(args)
  m_strict_math__abs_long.release_args()
  value
}

///|
let m_strict_math__acos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"acos", b"(D)D", true,
)

///|
/// Returns the arc cosine of a value; the returned angle is in the range 0.0 through pi.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#acos(double)>
pub fn StrictMath::acos(a : Double) -> Double {
  let args = m_strict_math__acos.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__acos.invoke_static_f64(args)
  m_strict_math__acos.release_args()
  value
}

///|
let m_strict_math__add_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"addExact", b"(II)I", true,
)

///|
/// Returns the sum of its arguments, throwing an exception if the result overflows an `int`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#addExact(int,%20int)>
pub fn StrictMath::add_exact(x : Int32, y : Int32) -> Int32 {
  let args = m_strict_math__add_exact.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__add_exact.invoke_static_i32(args)
  m_strict_math__add_exact.release_args()
  value
}

///|
let m_strict_math__add_exact_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"addExact", b"(JJ)J", true,
)

///|
/// Returns the sum of its arguments, throwing an exception if the result overflows a `long`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#addExact(long,%20long)>
pub fn StrictMath::add_exact_long_long(x : Int64, y : Int64) -> Int64 {
  let args = m_strict_math__add_exact_long_long.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__add_exact_long_long.invoke_static_i64(args)
  m_strict_math__add_exact_long_long.release_args()
  value
}

///|
let m_strict_math__asin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"asin", b"(D)D", true,
)

///|
/// Returns the arc sine of a value; the returned angle is in the range -pi/2 through pi/2.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#asin(double)>
pub fn StrictMath::asin(a : Double) -> Double {
  let args = m_strict_math__asin.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__asin.invoke_static_f64(args)
  m_strict_math__asin.release_args()
  value
}

///|
let m_strict_math__atan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"atan", b"(D)D", true,
)

///|
/// Returns the arc tangent of a value; the returned angle is in the range -pi/2 through pi/2.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#atan(double)>
pub fn StrictMath::atan(a : Double) -> Double {
  let args = m_strict_math__atan.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__atan.invoke_static_f64(args)
  m_strict_math__atan.release_args()
  value
}

///|
let m_strict_math__atan2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"atan2", b"(DD)D", true,
)

///|
/// Returns the angle theta from the conversion of rectangular coordinates (`x`,&nbsp;`y`) to polar coordinates (r,&nbsp;theta).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#atan2(double,%20double)>
pub fn StrictMath::atan2(y : Double, x : Double) -> Double {
  let args = m_strict_math__atan2.borrow_args(2)
  args.set_f64(0, y)
  args.set_f64(1, x)
  let value = m_strict_math__atan2.invoke_static_f64(args)
  m_strict_math__atan2.release_args()
  value
}

///|
let m_strict_math__cbrt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"cbrt", b"(D)D", true,
)

///|
/// Returns the cube root of a `double` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#cbrt(double)>
pub fn StrictMath::cbrt(a : Double) -> Double {
  let args = m_strict_math__cbrt.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__cbrt.invoke_static_f64(args)
  m_strict_math__cbrt.release_args()
  value
}

///|
let m_strict_math__ceil : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ceil", b"(D)D", true,
)

///|
/// Returns the smallest (closest to negative infinity) `double` value that is greater than or equal to the argument and is equal to a mathematical integer.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ceil(double)>
pub fn StrictMath::ceil(a : Double) -> Double {
  let args = m_strict_math__ceil.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__ceil.invoke_static_f64(args)
  m_strict_math__ceil.release_args()
  value
}

///|
let m_strict_math__ceil_div : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ceilDiv", b"(II)I", true,
)

///|
/// Returns the smallest (closest to negative infinity) `int` value that is greater than or equal to the algebraic quotient.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ceilDiv(int,%20int)>
pub fn StrictMath::ceil_div(
  x : Int32,
  y : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__ceil_div.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__ceil_div.invoke_static_i32(args)
  m_strict_math__ceil_div.release_args()
  value
}

///|
pub fn StrictMath::ceil_div_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__ceil_div_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ceilDivExact", b"(II)I", true,
)

///|
/// Returns the smallest (closest to negative infinity) `int` value that is greater than or equal to the algebraic quotient.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ceilDivExact(int,%20int)>
pub fn StrictMath::ceil_div_exact(
  x : Int32,
  y : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__ceil_div_exact.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__ceil_div_exact.invoke_static_i32(args)
  m_strict_math__ceil_div_exact.release_args()
  value
}

///|
pub fn StrictMath::ceil_div_exact_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__ceil_div_exact_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ceilDivExact", b"(JJ)J", true,
)

///|
/// Returns the smallest (closest to negative infinity) `long` value that is greater than or equal to the algebraic quotient.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ceilDivExact(long,%20long)>
pub fn StrictMath::ceil_div_exact_long_long(
  x : Int64,
  y : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__ceil_div_exact_long_long.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__ceil_div_exact_long_long.invoke_static_i64(args)
  m_strict_math__ceil_div_exact_long_long.release_args()
  value
}

///|
pub fn StrictMath::ceil_div_exact_long_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__ceil_div_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ceilDiv", b"(JI)J", true,
)

///|
/// Returns the smallest (closest to negative infinity) `long` value that is greater than or equal to the algebraic quotient.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ceilDiv(long,%20int)>
pub fn StrictMath::ceil_div_long_int(
  x : Int64,
  y : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__ceil_div_long_int.borrow_args(2)
  args.set_i64(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__ceil_div_long_int.invoke_static_i64(args)
  m_strict_math__ceil_div_long_int.release_args()
  value
}

///|
pub fn StrictMath::ceil_div_long_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__ceil_div_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ceilDiv", b"(JJ)J", true,
)

///|
/// Returns the smallest (closest to negative infinity) `long` value that is greater than or equal to the algebraic quotient.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ceilDiv(long,%20long)>
pub fn StrictMath::ceil_div_long_long(
  x : Int64,
  y : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__ceil_div_long_long.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__ceil_div_long_long.invoke_static_i64(args)
  m_strict_math__ceil_div_long_long.release_args()
  value
}

///|
pub fn StrictMath::ceil_div_long_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__ceil_mod : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ceilMod", b"(II)I", true,
)

///|
/// Returns the ceiling modulus of the `int` arguments.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ceilMod(int,%20int)>
pub fn StrictMath::ceil_mod(
  x : Int32,
  y : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__ceil_mod.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__ceil_mod.invoke_static_i32(args)
  m_strict_math__ceil_mod.release_args()
  value
}

///|
pub fn StrictMath::ceil_mod_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__ceil_mod_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ceilMod", b"(JI)I", true,
)

///|
/// Returns the ceiling modulus of the `long` and `int` arguments.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ceilMod(long,%20int)>
pub fn StrictMath::ceil_mod_long_int(
  x : Int64,
  y : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__ceil_mod_long_int.borrow_args(2)
  args.set_i64(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__ceil_mod_long_int.invoke_static_i32(args)
  m_strict_math__ceil_mod_long_int.release_args()
  value
}

///|
pub fn StrictMath::ceil_mod_long_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__ceil_mod_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ceilMod", b"(JJ)J", true,
)

///|
/// Returns the ceiling modulus of the `long` arguments.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ceilMod(long,%20long)>
pub fn StrictMath::ceil_mod_long_long(
  x : Int64,
  y : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__ceil_mod_long_long.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__ceil_mod_long_long.invoke_static_i64(args)
  m_strict_math__ceil_mod_long_long.release_args()
  value
}

///|
pub fn StrictMath::ceil_mod_long_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__clamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"clamp", b"(DDD)D", true,
)

///|
/// Clamps the value to fit between min and max.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#clamp(double,%20double,%20double)>
pub fn StrictMath::clamp(
  value : Double,
  min : Double,
  max : Double,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__clamp.borrow_args(3)
  args.set_f64(0, value)
  args.set_f64(1, min)
  args.set_f64(2, max)
  let value = m_strict_math__clamp.invoke_static_f64(args)
  m_strict_math__clamp.release_args()
  value
}

///|
pub fn StrictMath::clamp_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__clamp_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"clamp", b"(FFF)F", true,
)

///|
/// Clamps the value to fit between min and max.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#clamp(float,%20float,%20float)>
pub fn StrictMath::clamp_float_float_float(
  value : Float,
  min : Float,
  max : Float,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__clamp_float_float_float.borrow_args(3)
  args.set_f32(0, value)
  args.set_f32(1, min)
  args.set_f32(2, max)
  let value = m_strict_math__clamp_float_float_float.invoke_static_f32(args)
  m_strict_math__clamp_float_float_float.release_args()
  value
}

///|
pub fn StrictMath::clamp_float_float_float_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__clamp_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"clamp", b"(JII)I", true,
)

///|
/// Clamps the value to fit between min and max.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#clamp(long,%20int,%20int)>
pub fn StrictMath::clamp_long_int_int(
  value : Int64,
  min : Int32,
  max : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__clamp_long_int_int.borrow_args(3)
  args.set_i64(0, value)
  args.set_i32(1, min)
  args.set_i32(2, max)
  let value = m_strict_math__clamp_long_int_int.invoke_static_i32(args)
  m_strict_math__clamp_long_int_int.release_args()
  value
}

///|
pub fn StrictMath::clamp_long_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__clamp_long_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"clamp", b"(JJJ)J", true,
)

///|
/// Clamps the value to fit between min and max.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#clamp(long,%20long,%20long)>
pub fn StrictMath::clamp_long_long_long(
  value : Int64,
  min : Int64,
  max : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__clamp_long_long_long.borrow_args(3)
  args.set_i64(0, value)
  args.set_i64(1, min)
  args.set_i64(2, max)
  let value = m_strict_math__clamp_long_long_long.invoke_static_i64(args)
  m_strict_math__clamp_long_long_long.release_args()
  value
}

///|
pub fn StrictMath::clamp_long_long_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__copy_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"copySign", b"(DD)D", true,
)

///|
/// Returns the first floating-point argument with the sign of the second floating-point argument.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#copySign(double,%20double)>
pub fn StrictMath::copy_sign(magnitude : Double, sign : Double) -> Double {
  let args = m_strict_math__copy_sign.borrow_args(2)
  args.set_f64(0, magnitude)
  args.set_f64(1, sign)
  let value = m_strict_math__copy_sign.invoke_static_f64(args)
  m_strict_math__copy_sign.release_args()
  value
}

///|
let m_strict_math__copy_sign_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"copySign", b"(FF)F", true,
)

///|
/// Returns the first floating-point argument with the sign of the second floating-point argument.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#copySign(float,%20float)>
pub fn StrictMath::copy_sign_float_float(
  magnitude : Float,
  sign : Float,
) -> Float {
  let args = m_strict_math__copy_sign_float_float.borrow_args(2)
  args.set_f32(0, magnitude)
  args.set_f32(1, sign)
  let value = m_strict_math__copy_sign_float_float.invoke_static_f32(args)
  m_strict_math__copy_sign_float_float.release_args()
  value
}

///|
let m_strict_math__cos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"cos", b"(D)D", true,
)

///|
/// Returns the trigonometric cosine of an angle.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#cos(double)>
pub fn StrictMath::cos(a : Double) -> Double {
  let args = m_strict_math__cos.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__cos.invoke_static_f64(args)
  m_strict_math__cos.release_args()
  value
}

///|
let m_strict_math__cosh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"cosh", b"(D)D", true,
)

///|
/// Returns the hyperbolic cosine of a `double` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#cosh(double)>
pub fn StrictMath::cosh(x : Double) -> Double {
  let args = m_strict_math__cosh.borrow_args(1)
  args.set_f64(0, x)
  let value = m_strict_math__cosh.invoke_static_f64(args)
  m_strict_math__cosh.release_args()
  value
}

///|
let m_strict_math__decrement_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"decrementExact", b"(I)I", true,
)

///|
/// Returns the argument decremented by one, throwing an exception if the result overflows an `int`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#decrementExact(int)>
pub fn StrictMath::decrement_exact(
  a : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_strict_math__decrement_exact.borrow_args(1)
  args.set_i32(0, a)
  let value = m_strict_math__decrement_exact.invoke_static_i32(args)
  m_strict_math__decrement_exact.release_args()
  value
}

///|
pub fn StrictMath::decrement_exact_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_strict_math__decrement_exact_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"decrementExact", b"(J)J", true,
)

///|
/// Returns the argument decremented by one, throwing an exception if the result overflows a `long`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#decrementExact(long)>
pub fn StrictMath::decrement_exact_long(
  a : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_strict_math__decrement_exact_long.borrow_args(1)
  args.set_i64(0, a)
  let value = m_strict_math__decrement_exact_long.invoke_static_i64(args)
  m_strict_math__decrement_exact_long.release_args()
  value
}

///|
pub fn StrictMath::decrement_exact_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_strict_math__divide_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"divideExact", b"(II)I", true,
)

///|
/// Returns the quotient of the arguments, throwing an exception if the result overflows an `int`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#divideExact(int,%20int)>
pub fn StrictMath::divide_exact(
  x : Int32,
  y : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__divide_exact.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__divide_exact.invoke_static_i32(args)
  m_strict_math__divide_exact.release_args()
  value
}

///|
pub fn StrictMath::divide_exact_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__divide_exact_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"divideExact", b"(JJ)J", true,
)

///|
/// Returns the quotient of the arguments, throwing an exception if the result overflows a `long`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#divideExact(long,%20long)>
pub fn StrictMath::divide_exact_long_long(
  x : Int64,
  y : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__divide_exact_long_long.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__divide_exact_long_long.invoke_static_i64(args)
  m_strict_math__divide_exact_long_long.release_args()
  value
}

///|
pub fn StrictMath::divide_exact_long_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__exp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"exp", b"(D)D", true,
)

///|
/// Returns Euler's number e raised to the power of a `double` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#exp(double)>
pub fn StrictMath::exp(a : Double) -> Double {
  let args = m_strict_math__exp.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__exp.invoke_static_f64(args)
  m_strict_math__exp.release_args()
  value
}

///|
let m_strict_math__expm1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"expm1", b"(D)D", true,
)

///|
/// Returns ex&nbsp;-1. Note that for values of x near 0, the exact sum of `expm1(x)`&nbsp;+&nbsp;1 is much closer to the true result of ex than `exp(x)`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#expm1(double)>
pub fn StrictMath::expm1(x : Double) -> Double {
  let args = m_strict_math__expm1.borrow_args(1)
  args.set_f64(0, x)
  let value = m_strict_math__expm1.invoke_static_f64(args)
  m_strict_math__expm1.release_args()
  value
}

///|
let m_strict_math__floor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"floor", b"(D)D", true,
)

///|
/// Returns the largest (closest to positive infinity) `double` value that is less than or equal to the argument and is equal to a mathematical integer.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#floor(double)>
pub fn StrictMath::floor(a : Double) -> Double {
  let args = m_strict_math__floor.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__floor.invoke_static_f64(args)
  m_strict_math__floor.release_args()
  value
}

///|
let m_strict_math__floor_div : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"floorDiv", b"(II)I", true,
)

///|
/// Returns the largest (closest to positive infinity) `int` value that is less than or equal to the algebraic quotient.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#floorDiv(int,%20int)>
pub fn StrictMath::floor_div(x : Int32, y : Int32) -> Int32 {
  let args = m_strict_math__floor_div.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__floor_div.invoke_static_i32(args)
  m_strict_math__floor_div.release_args()
  value
}

///|
let m_strict_math__floor_div_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"floorDivExact", b"(II)I", true,
)

///|
/// Returns the largest (closest to positive infinity) `int` value that is less than or equal to the algebraic quotient.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#floorDivExact(int,%20int)>
pub fn StrictMath::floor_div_exact(
  x : Int32,
  y : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__floor_div_exact.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__floor_div_exact.invoke_static_i32(args)
  m_strict_math__floor_div_exact.release_args()
  value
}

///|
pub fn StrictMath::floor_div_exact_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__floor_div_exact_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"floorDivExact", b"(JJ)J", true,
)

///|
/// Returns the largest (closest to positive infinity) `long` value that is less than or equal to the algebraic quotient.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#floorDivExact(long,%20long)>
pub fn StrictMath::floor_div_exact_long_long(
  x : Int64,
  y : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__floor_div_exact_long_long.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__floor_div_exact_long_long.invoke_static_i64(args)
  m_strict_math__floor_div_exact_long_long.release_args()
  value
}

///|
pub fn StrictMath::floor_div_exact_long_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_strict_math__floor_div_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"floorDiv", b"(JI)J", true,
)

///|
/// Returns the largest (closest to positive infinity) `long` value that is less than or equal to the algebraic quotient.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#floorDiv(long,%20int)>
pub fn StrictMath::floor_div_long_int(
  x : Int64,
  y : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_strict_math__floor_div_long_int.borrow_args(2)
  args.set_i64(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__floor_div_long_int.invoke_static_i64(args)
  m_strict_math__floor_div_long_int.release_args()
  value
}

///|
pub fn StrictMath::floor_div_long_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_strict_math__floor_div_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"floorDiv", b"(JJ)J", true,
)

///|
/// Returns the largest (closest to positive infinity) `long` value that is less than or equal to the algebraic quotient.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#floorDiv(long,%20long)>
pub fn StrictMath::floor_div_long_long(x : Int64, y : Int64) -> Int64 {
  let args = m_strict_math__floor_div_long_long.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__floor_div_long_long.invoke_static_i64(args)
  m_strict_math__floor_div_long_long.release_args()
  value
}

///|
let m_strict_math__floor_mod : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"floorMod", b"(II)I", true,
)

///|
/// Returns the floor modulus of the `int` arguments.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#floorMod(int,%20int)>
pub fn StrictMath::floor_mod(x : Int32, y : Int32) -> Int32 {
  let args = m_strict_math__floor_mod.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__floor_mod.invoke_static_i32(args)
  m_strict_math__floor_mod.release_args()
  value
}

///|
let m_strict_math__floor_mod_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"floorMod", b"(JI)I", true,
)

///|
/// Returns the floor modulus of the `long` and `int` arguments.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#floorMod(long,%20int)>
pub fn StrictMath::floor_mod_long_int(
  x : Int64,
  y : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_strict_math__floor_mod_long_int.borrow_args(2)
  args.set_i64(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__floor_mod_long_int.invoke_static_i32(args)
  m_strict_math__floor_mod_long_int.release_args()
  value
}

///|
pub fn StrictMath::floor_mod_long_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_strict_math__floor_mod_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"floorMod", b"(JJ)J", true,
)

///|
/// Returns the floor modulus of the `long` arguments.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#floorMod(long,%20long)>
pub fn StrictMath::floor_mod_long_long(x : Int64, y : Int64) -> Int64 {
  let args = m_strict_math__floor_mod_long_long.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__floor_mod_long_long.invoke_static_i64(args)
  m_strict_math__floor_mod_long_long.release_args()
  value
}

///|
let m_strict_math__fma : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"fma", b"(DDD)D", true,
)

///|
/// Returns the fused multiply add of the three arguments; that is, returns the exact product of the first two arguments summed with the third argument and then rounded once to the nearest `double`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#fma(double,%20double,%20double)>
pub fn StrictMath::fma(
  a : Double,
  b : Double,
  c : Double,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_strict_math__fma.borrow_args(3)
  args.set_f64(0, a)
  args.set_f64(1, b)
  args.set_f64(2, c)
  let value = m_strict_math__fma.invoke_static_f64(args)
  m_strict_math__fma.release_args()
  value
}

///|
pub fn StrictMath::fma_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_strict_math__fma_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"fma", b"(FFF)F", true,
)

///|
/// Returns the fused multiply add of the three arguments; that is, returns the exact product of the first two arguments summed with the third argument and then rounded once to the nearest `float`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#fma(float,%20float,%20float)>
pub fn StrictMath::fma_float_float_float(
  a : Float,
  b : Float,
  c : Float,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_strict_math__fma_float_float_float.borrow_args(3)
  args.set_f32(0, a)
  args.set_f32(1, b)
  args.set_f32(2, c)
  let value = m_strict_math__fma_float_float_float.invoke_static_f32(args)
  m_strict_math__fma_float_float_float.release_args()
  value
}

///|
pub fn StrictMath::fma_float_float_float_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_strict_math__get_exponent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"getExponent", b"(D)I", true,
)

///|
/// Returns the unbiased exponent used in the representation of a `double`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#getExponent(double)>
pub fn StrictMath::get_exponent(d : Double) -> Int32 {
  let args = m_strict_math__get_exponent.borrow_args(1)
  args.set_f64(0, d)
  let value = m_strict_math__get_exponent.invoke_static_i32(args)
  m_strict_math__get_exponent.release_args()
  value
}

///|
let m_strict_math__get_exponent_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"getExponent", b"(F)I", true,
)

///|
/// Returns the unbiased exponent used in the representation of a `float`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#getExponent(float)>
pub fn StrictMath::get_exponent_float(f : Float) -> Int32 {
  let args = m_strict_math__get_exponent_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_strict_math__get_exponent_float.invoke_static_i32(args)
  m_strict_math__get_exponent_float.release_args()
  value
}

///|
let m_strict_math__hypot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"hypot", b"(DD)D", true,
)

///|
/// Returns sqrt(x2&nbsp;+y2) without intermediate overflow or underflow.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#hypot(double,%20double)>
pub fn StrictMath::hypot(x : Double, y : Double) -> Double {
  let args = m_strict_math__hypot.borrow_args(2)
  args.set_f64(0, x)
  args.set_f64(1, y)
  let value = m_strict_math__hypot.invoke_static_f64(args)
  m_strict_math__hypot.release_args()
  value
}

///|
let m_strict_math__iee_eremainder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"IEEEremainder", b"(DD)D", true,
)

///|
/// Computes the remainder operation on two arguments as prescribed by the IEEE 754 standard.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#IEEEremainder(double,%20double)>
pub fn StrictMath::iee_eremainder(f1 : Double, f2 : Double) -> Double {
  let args = m_strict_math__iee_eremainder.borrow_args(2)
  args.set_f64(0, f1)
  args.set_f64(1, f2)
  let value = m_strict_math__iee_eremainder.invoke_static_f64(args)
  m_strict_math__iee_eremainder.release_args()
  value
}

///|
let m_strict_math__increment_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"incrementExact", b"(I)I", true,
)

///|
/// Returns the argument incremented by one, throwing an exception if the result overflows an `int`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#incrementExact(int)>
pub fn StrictMath::increment_exact(
  a : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_strict_math__increment_exact.borrow_args(1)
  args.set_i32(0, a)
  let value = m_strict_math__increment_exact.invoke_static_i32(args)
  m_strict_math__increment_exact.release_args()
  value
}

///|
pub fn StrictMath::increment_exact_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_strict_math__increment_exact_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"incrementExact", b"(J)J", true,
)

///|
/// Returns the argument incremented by one, throwing an exception if the result overflows a `long`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#incrementExact(long)>
pub fn StrictMath::increment_exact_long(
  a : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_strict_math__increment_exact_long.borrow_args(1)
  args.set_i64(0, a)
  let value = m_strict_math__increment_exact_long.invoke_static_i64(args)
  m_strict_math__increment_exact_long.release_args()
  value
}

///|
pub fn StrictMath::increment_exact_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_strict_math__log : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"log", b"(D)D", true,
)

///|
/// Returns the natural logarithm (base e) of a `double` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#log(double)>
pub fn StrictMath::log(a : Double) -> Double {
  let args = m_strict_math__log.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__log.invoke_static_f64(args)
  m_strict_math__log.release_args()
  value
}

///|
let m_strict_math__log10 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"log10", b"(D)D", true,
)

///|
/// Returns the base 10 logarithm of a `double` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#log10(double)>
pub fn StrictMath::log10(a : Double) -> Double {
  let args = m_strict_math__log10.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__log10.invoke_static_f64(args)
  m_strict_math__log10.release_args()
  value
}

///|
let m_strict_math__log1p : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"log1p", b"(D)D", true,
)

///|
/// Returns the natural logarithm of the sum of the argument and 1.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#log1p(double)>
pub fn StrictMath::log1p(x : Double) -> Double {
  let args = m_strict_math__log1p.borrow_args(1)
  args.set_f64(0, x)
  let value = m_strict_math__log1p.invoke_static_f64(args)
  m_strict_math__log1p.release_args()
  value
}

///|
let m_strict_math__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"max", b"(DD)D", true,
)

///|
/// Returns the greater of two `double` values.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#max(double,%20double)>
pub fn StrictMath::max(a : Double, b : Double) -> Double {
  let args = m_strict_math__max.borrow_args(2)
  args.set_f64(0, a)
  args.set_f64(1, b)
  let value = m_strict_math__max.invoke_static_f64(args)
  m_strict_math__max.release_args()
  value
}

///|
let m_strict_math__max_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"max", b"(FF)F", true,
)

///|
/// Returns the greater of two `float` values.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#max(float,%20float)>
pub fn StrictMath::max_float_float(a : Float, b : Float) -> Float {
  let args = m_strict_math__max_float_float.borrow_args(2)
  args.set_f32(0, a)
  args.set_f32(1, b)
  let value = m_strict_math__max_float_float.invoke_static_f32(args)
  m_strict_math__max_float_float.release_args()
  value
}

///|
let m_strict_math__max_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"max", b"(II)I", true,
)

///|
/// Returns the greater of two `int` values.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#max(int,%20int)>
pub fn StrictMath::max_int_int(a : Int32, b : Int32) -> Int32 {
  let args = m_strict_math__max_int_int.borrow_args(2)
  args.set_i32(0, a)
  args.set_i32(1, b)
  let value = m_strict_math__max_int_int.invoke_static_i32(args)
  m_strict_math__max_int_int.release_args()
  value
}

///|
let m_strict_math__max_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"max", b"(JJ)J", true,
)

///|
/// Returns the greater of two `long` values.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#max(long,%20long)>
pub fn StrictMath::max_long_long(a : Int64, b : Int64) -> Int64 {
  let args = m_strict_math__max_long_long.borrow_args(2)
  args.set_i64(0, a)
  args.set_i64(1, b)
  let value = m_strict_math__max_long_long.invoke_static_i64(args)
  m_strict_math__max_long_long.release_args()
  value
}

///|
let m_strict_math__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"min", b"(DD)D", true,
)

///|
/// Returns the smaller of two `double` values.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#min(double,%20double)>
pub fn StrictMath::min(a : Double, b : Double) -> Double {
  let args = m_strict_math__min.borrow_args(2)
  args.set_f64(0, a)
  args.set_f64(1, b)
  let value = m_strict_math__min.invoke_static_f64(args)
  m_strict_math__min.release_args()
  value
}

///|
let m_strict_math__min_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"min", b"(FF)F", true,
)

///|
/// Returns the smaller of two `float` values.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#min(float,%20float)>
pub fn StrictMath::min_float_float(a : Float, b : Float) -> Float {
  let args = m_strict_math__min_float_float.borrow_args(2)
  args.set_f32(0, a)
  args.set_f32(1, b)
  let value = m_strict_math__min_float_float.invoke_static_f32(args)
  m_strict_math__min_float_float.release_args()
  value
}

///|
let m_strict_math__min_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"min", b"(II)I", true,
)

///|
/// Returns the smaller of two `int` values.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#min(int,%20int)>
pub fn StrictMath::min_int_int(a : Int32, b : Int32) -> Int32 {
  let args = m_strict_math__min_int_int.borrow_args(2)
  args.set_i32(0, a)
  args.set_i32(1, b)
  let value = m_strict_math__min_int_int.invoke_static_i32(args)
  m_strict_math__min_int_int.release_args()
  value
}

///|
let m_strict_math__min_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"min", b"(JJ)J", true,
)

///|
/// Returns the smaller of two `long` values.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#min(long,%20long)>
pub fn StrictMath::min_long_long(a : Int64, b : Int64) -> Int64 {
  let args = m_strict_math__min_long_long.borrow_args(2)
  args.set_i64(0, a)
  args.set_i64(1, b)
  let value = m_strict_math__min_long_long.invoke_static_i64(args)
  m_strict_math__min_long_long.release_args()
  value
}

///|
let m_strict_math__multiply_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"multiplyExact", b"(II)I", true,
)

///|
/// Returns the product of the arguments, throwing an exception if the result overflows an `int`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#multiplyExact(int,%20int)>
pub fn StrictMath::multiply_exact(x : Int32, y : Int32) -> Int32 {
  let args = m_strict_math__multiply_exact.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__multiply_exact.invoke_static_i32(args)
  m_strict_math__multiply_exact.release_args()
  value
}

///|
let m_strict_math__multiply_exact_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"multiplyExact", b"(JI)J", true,
)

///|
/// Returns the product of the arguments, throwing an exception if the result overflows a `long`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#multiplyExact(long,%20int)>
pub fn StrictMath::multiply_exact_long_int(
  x : Int64,
  y : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_strict_math__multiply_exact_long_int.borrow_args(2)
  args.set_i64(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__multiply_exact_long_int.invoke_static_i64(args)
  m_strict_math__multiply_exact_long_int.release_args()
  value
}

///|
pub fn StrictMath::multiply_exact_long_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_strict_math__multiply_exact_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"multiplyExact", b"(JJ)J", true,
)

///|
/// Returns the product of the arguments, throwing an exception if the result overflows a `long`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#multiplyExact(long,%20long)>
pub fn StrictMath::multiply_exact_long_long(x : Int64, y : Int64) -> Int64 {
  let args = m_strict_math__multiply_exact_long_long.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__multiply_exact_long_long.invoke_static_i64(args)
  m_strict_math__multiply_exact_long_long.release_args()
  value
}

///|
let m_strict_math__multiply_full : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"multiplyFull", b"(II)J", true,
)

///|
/// Returns the exact mathematical product of the arguments.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#multiplyFull(int,%20int)>
pub fn StrictMath::multiply_full(
  x : Int32,
  y : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_strict_math__multiply_full.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__multiply_full.invoke_static_i64(args)
  m_strict_math__multiply_full.release_args()
  value
}

///|
pub fn StrictMath::multiply_full_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_strict_math__multiply_high : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"multiplyHigh", b"(JJ)J", true,
)

///|
/// Returns as a `long` the most significant 64 bits of the 128-bit product of two 64-bit factors.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#multiplyHigh(long,%20long)>
pub fn StrictMath::multiply_high(
  x : Int64,
  y : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_strict_math__multiply_high.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__multiply_high.invoke_static_i64(args)
  m_strict_math__multiply_high.release_args()
  value
}

///|
pub fn StrictMath::multiply_high_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_strict_math__negate_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"negateExact", b"(I)I", true,
)

///|
/// Returns the negation of the argument, throwing an exception if the result overflows an `int`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#negateExact(int)>
pub fn StrictMath::negate_exact(a : Int32) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_strict_math__negate_exact.borrow_args(1)
  args.set_i32(0, a)
  let value = m_strict_math__negate_exact.invoke_static_i32(args)
  m_strict_math__negate_exact.release_args()
  value
}

///|
pub fn StrictMath::negate_exact_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_strict_math__negate_exact_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"negateExact", b"(J)J", true,
)

///|
/// Returns the negation of the argument, throwing an exception if the result overflows a `long`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#negateExact(long)>
pub fn StrictMath::negate_exact_long(
  a : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_strict_math__negate_exact_long.borrow_args(1)
  args.set_i64(0, a)
  let value = m_strict_math__negate_exact_long.invoke_static_i64(args)
  m_strict_math__negate_exact_long.release_args()
  value
}

///|
pub fn StrictMath::negate_exact_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_strict_math__next_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"nextAfter", b"(DD)D", true,
)

///|
/// Returns the floating-point number adjacent to the first argument in the direction of the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#nextAfter(double,%20double)>
pub fn StrictMath::next_after(start : Double, direction : Double) -> Double {
  let args = m_strict_math__next_after.borrow_args(2)
  args.set_f64(0, start)
  args.set_f64(1, direction)
  let value = m_strict_math__next_after.invoke_static_f64(args)
  m_strict_math__next_after.release_args()
  value
}

///|
let m_strict_math__next_after_float_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"nextAfter", b"(FD)F", true,
)

///|
/// Returns the floating-point number adjacent to the first argument in the direction of the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#nextAfter(float,%20double)>
pub fn StrictMath::next_after_float_double(
  start : Float,
  direction : Double,
) -> Float {
  let args = m_strict_math__next_after_float_double.borrow_args(2)
  args.set_f32(0, start)
  args.set_f64(1, direction)
  let value = m_strict_math__next_after_float_double.invoke_static_f32(args)
  m_strict_math__next_after_float_double.release_args()
  value
}

///|
let m_strict_math__next_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"nextDown", b"(D)D", true,
)

///|
/// Returns the floating-point value adjacent to `d` in the direction of negative infinity.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#nextDown(double)>
pub fn StrictMath::next_down(d : Double) -> Double {
  let args = m_strict_math__next_down.borrow_args(1)
  args.set_f64(0, d)
  let value = m_strict_math__next_down.invoke_static_f64(args)
  m_strict_math__next_down.release_args()
  value
}

///|
let m_strict_math__next_down_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"nextDown", b"(F)F", true,
)

///|
/// Returns the floating-point value adjacent to `f` in the direction of negative infinity.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#nextDown(float)>
pub fn StrictMath::next_down_float(f : Float) -> Float {
  let args = m_strict_math__next_down_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_strict_math__next_down_float.invoke_static_f32(args)
  m_strict_math__next_down_float.release_args()
  value
}

///|
let m_strict_math__next_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"nextUp", b"(D)D", true,
)

///|
/// Returns the floating-point value adjacent to `d` in the direction of positive infinity.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#nextUp(double)>
pub fn StrictMath::next_up(d : Double) -> Double {
  let args = m_strict_math__next_up.borrow_args(1)
  args.set_f64(0, d)
  let value = m_strict_math__next_up.invoke_static_f64(args)
  m_strict_math__next_up.release_args()
  value
}

///|
let m_strict_math__next_up_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"nextUp", b"(F)F", true,
)

///|
/// Returns the floating-point value adjacent to `f` in the direction of positive infinity.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#nextUp(float)>
pub fn StrictMath::next_up_float(f : Float) -> Float {
  let args = m_strict_math__next_up_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_strict_math__next_up_float.invoke_static_f32(args)
  m_strict_math__next_up_float.release_args()
  value
}

///|
let m_strict_math__pow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"pow", b"(DD)D", true,
)

///|
/// Returns the value of the first argument raised to the power of the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#pow(double,%20double)>
pub fn StrictMath::pow(a : Double, b : Double) -> Double {
  let args = m_strict_math__pow.borrow_args(2)
  args.set_f64(0, a)
  args.set_f64(1, b)
  let value = m_strict_math__pow.invoke_static_f64(args)
  m_strict_math__pow.release_args()
  value
}

///|
let m_strict_math__random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"random", b"()D", true,
)

///|
/// Returns a `double` value with a positive sign, greater than or equal to `0.0` and less than `1.0`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#random()>
pub fn StrictMath::random() -> Double {
  let value = m_strict_math__random.invoke_static_f64_0()
  value
}

///|
let m_strict_math__rint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"rint", b"(D)D", true,
)

///|
/// Returns the `double` value that is closest in value to the argument and is equal to a mathematical integer.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#rint(double)>
pub fn StrictMath::rint(a : Double) -> Double {
  let args = m_strict_math__rint.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__rint.invoke_static_f64(args)
  m_strict_math__rint.release_args()
  value
}

///|
let m_strict_math__round : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"round", b"(D)J", true,
)

///|
/// Returns the closest `long` to the argument, with ties rounding to positive infinity.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#round(double)>
pub fn StrictMath::round(a : Double) -> Int64 {
  let args = m_strict_math__round.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__round.invoke_static_i64(args)
  m_strict_math__round.release_args()
  value
}

///|
let m_strict_math__round_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"round", b"(F)I", true,
)

///|
/// Returns the closest `int` to the argument, with ties rounding to positive infinity.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#round(float)>
pub fn StrictMath::round_float(a : Float) -> Int32 {
  let args = m_strict_math__round_float.borrow_args(1)
  args.set_f32(0, a)
  let value = m_strict_math__round_float.invoke_static_i32(args)
  m_strict_math__round_float.release_args()
  value
}

///|
let m_strict_math__scalb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"scalb", b"(DI)D", true,
)

///|
/// Returns `d` &times; 2`scaleFactor` rounded as if performed by a single correctly rounded floating-point multiply.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#scalb(double,%20int)>
pub fn StrictMath::scalb(d : Double, scale_factor : Int32) -> Double {
  let args = m_strict_math__scalb.borrow_args(2)
  args.set_f64(0, d)
  args.set_i32(1, scale_factor)
  let value = m_strict_math__scalb.invoke_static_f64(args)
  m_strict_math__scalb.release_args()
  value
}

///|
let m_strict_math__scalb_float_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"scalb", b"(FI)F", true,
)

///|
/// Returns `f` &times; 2`scaleFactor` rounded as if performed by a single correctly rounded floating-point multiply.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#scalb(float,%20int)>
pub fn StrictMath::scalb_float_int(f : Float, scale_factor : Int32) -> Float {
  let args = m_strict_math__scalb_float_int.borrow_args(2)
  args.set_f32(0, f)
  args.set_i32(1, scale_factor)
  let value = m_strict_math__scalb_float_int.invoke_static_f32(args)
  m_strict_math__scalb_float_int.release_args()
  value
}

///|
let m_strict_math__signum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"signum", b"(D)D", true,
)

///|
/// Returns the signum function of the argument; zero if the argument is zero, 1.0 if the argument is greater than zero, -1.0 if the argument is less than zero.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#signum(double)>
pub fn StrictMath::signum(d : Double) -> Double {
  let args = m_strict_math__signum.borrow_args(1)
  args.set_f64(0, d)
  let value = m_strict_math__signum.invoke_static_f64(args)
  m_strict_math__signum.release_args()
  value
}

///|
let m_strict_math__signum_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"signum", b"(F)F", true,
)

///|
/// Returns the signum function of the argument; zero if the argument is zero, 1.0f if the argument is greater than zero, -1.0f if the argument is less than zero.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#signum(float)>
pub fn StrictMath::signum_float(f : Float) -> Float {
  let args = m_strict_math__signum_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_strict_math__signum_float.invoke_static_f32(args)
  m_strict_math__signum_float.release_args()
  value
}

///|
let m_strict_math__sin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"sin", b"(D)D", true,
)

///|
/// Returns the trigonometric sine of an angle.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#sin(double)>
pub fn StrictMath::sin(a : Double) -> Double {
  let args = m_strict_math__sin.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__sin.invoke_static_f64(args)
  m_strict_math__sin.release_args()
  value
}

///|
let m_strict_math__sinh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"sinh", b"(D)D", true,
)

///|
/// Returns the hyperbolic sine of a `double` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#sinh(double)>
pub fn StrictMath::sinh(x : Double) -> Double {
  let args = m_strict_math__sinh.borrow_args(1)
  args.set_f64(0, x)
  let value = m_strict_math__sinh.invoke_static_f64(args)
  m_strict_math__sinh.release_args()
  value
}

///|
let m_strict_math__sqrt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"sqrt", b"(D)D", true,
)

///|
/// Returns the correctly rounded positive square root of a `double` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#sqrt(double)>
pub fn StrictMath::sqrt(a : Double) -> Double {
  let args = m_strict_math__sqrt.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__sqrt.invoke_static_f64(args)
  m_strict_math__sqrt.release_args()
  value
}

///|
let m_strict_math__subtract_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"subtractExact", b"(II)I", true,
)

///|
/// Returns the difference of the arguments, throwing an exception if the result overflows an `int`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#subtractExact(int,%20int)>
pub fn StrictMath::subtract_exact(x : Int32, y : Int32) -> Int32 {
  let args = m_strict_math__subtract_exact.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_strict_math__subtract_exact.invoke_static_i32(args)
  m_strict_math__subtract_exact.release_args()
  value
}

///|
let m_strict_math__subtract_exact_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"subtractExact", b"(JJ)J", true,
)

///|
/// Returns the difference of the arguments, throwing an exception if the result overflows a `long`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#subtractExact(long,%20long)>
pub fn StrictMath::subtract_exact_long_long(x : Int64, y : Int64) -> Int64 {
  let args = m_strict_math__subtract_exact_long_long.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__subtract_exact_long_long.invoke_static_i64(args)
  m_strict_math__subtract_exact_long_long.release_args()
  value
}

///|
let m_strict_math__tan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"tan", b"(D)D", true,
)

///|
/// Returns the trigonometric tangent of an angle.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#tan(double)>
pub fn StrictMath::tan(a : Double) -> Double {
  let args = m_strict_math__tan.borrow_args(1)
  args.set_f64(0, a)
  let value = m_strict_math__tan.invoke_static_f64(args)
  m_strict_math__tan.release_args()
  value
}

///|
let m_strict_math__tanh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"tanh", b"(D)D", true,
)

///|
/// Returns the hyperbolic tangent of a `double` value.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#tanh(double)>
pub fn StrictMath::tanh(x : Double) -> Double {
  let args = m_strict_math__tanh.borrow_args(1)
  args.set_f64(0, x)
  let value = m_strict_math__tanh.invoke_static_f64(args)
  m_strict_math__tanh.release_args()
  value
}

///|
let m_strict_math__to_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"toDegrees", b"(D)D", true,
)

///|
/// Converts an angle measured in radians to an approximately equivalent angle measured in degrees.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#toDegrees(double)>
pub fn StrictMath::to_degrees(angrad : Double) -> Double {
  let args = m_strict_math__to_degrees.borrow_args(1)
  args.set_f64(0, angrad)
  let value = m_strict_math__to_degrees.invoke_static_f64(args)
  m_strict_math__to_degrees.release_args()
  value
}

///|
let m_strict_math__to_int_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"toIntExact", b"(J)I", true,
)

///|
/// Returns the value of the `long` argument, throwing an exception if the value overflows an `int`.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#toIntExact(long)>
pub fn StrictMath::to_int_exact(value : Int64) -> Int32 {
  let args = m_strict_math__to_int_exact.borrow_args(1)
  args.set_i64(0, value)
  let value = m_strict_math__to_int_exact.invoke_static_i32(args)
  m_strict_math__to_int_exact.release_args()
  value
}

///|
let m_strict_math__to_radians : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"toRadians", b"(D)D", true,
)

///|
/// Converts an angle measured in degrees to an approximately equivalent angle measured in radians.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#toRadians(double)>
pub fn StrictMath::to_radians(angdeg : Double) -> Double {
  let args = m_strict_math__to_radians.borrow_args(1)
  args.set_f64(0, angdeg)
  let value = m_strict_math__to_radians.invoke_static_f64(args)
  m_strict_math__to_radians.release_args()
  value
}

///|
let m_strict_math__ulp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ulp", b"(D)D", true,
)

///|
/// Returns the size of an ulp of the argument.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ulp(double)>
pub fn StrictMath::ulp(d : Double) -> Double {
  let args = m_strict_math__ulp.borrow_args(1)
  args.set_f64(0, d)
  let value = m_strict_math__ulp.invoke_static_f64(args)
  m_strict_math__ulp.release_args()
  value
}

///|
let m_strict_math__ulp_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"ulp", b"(F)F", true,
)

///|
/// Returns the size of an ulp of the argument.
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#ulp(float)>
pub fn StrictMath::ulp_float(f : Float) -> Float {
  let args = m_strict_math__ulp_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_strict_math__ulp_float.invoke_static_f32(args)
  m_strict_math__ulp_float.release_args()
  value
}

///|
let m_strict_math__unsigned_multiply_high : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StrictMath", b"unsignedMultiplyHigh", b"(JJ)J", true,
)

///|
/// Returns as a `long` the most significant 64 bits of the unsigned 128-bit product of two unsigned 64-bit factors.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StrictMath#unsignedMultiplyHigh(long,%20long)>
pub fn StrictMath::unsigned_multiply_high(
  x : Int64,
  y : Int64,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_strict_math__unsigned_multiply_high.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_strict_math__unsigned_multiply_high.invoke_static_i64(args)
  m_strict_math__unsigned_multiply_high.release_args()
  value
}

///|
pub fn StrictMath::unsigned_multiply_high_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] StrictMath::cast(obj : T) -> StrictMath? {
  @JniRuntime.cast(obj.as_jobject())
}
